use std::{
    time::{
        Duration,
        Instant
    }
};

use actix_web::{
    App,
    HttpRequest,
    HttpResponse,
    HttpServer,
    Responder,
    http::header::ContentType,
    web::{self},
    Error,
    get,
    post,
};

use actix_ws::Message;
use futures_util::StreamExt;
use mongodb::{
    Collection,
    bson::{
        self,
        DateTime,
        doc,
        oid::{ObjectId},
    }
};

use serde::{Deserialize, Serialize};
use crate::db::connection::get_db;
use serde_json::{self, json};

use log::info;
use clap::Parser;
use tokio::{time::interval, sync::broadcast};
use std::time::{};
use env_logger;

mod db;


const PORT: u16 = 3000;
const SOCKET_PORT: u16 = 8080;

const DB_NAME: &str = "idle_game";


#[derive(Debug, Serialize, Deserialize)]
struct State
{
    visitor_count: usize,
}


#[derive(Debug, Serialize, Deserialize)]
struct ChatUser
{
    oid: String,
    username: String,
    message: String
}


const HEARTBEAT_INTERVAL: Duration = Duration::from_secs(5);
const CLIENT_TIMEOUT: Duration = Duration::from_secs(15);

pub async fn websocket(
    req: HttpRequest,
    body: web::Payload,
) -> Result<HttpResponse, Error> {

    let (response, mut session, mut stream) =
        actix_ws::handle(&req, body)?;

    actix_web::rt::spawn(async move {
        let mut last_heartbeat = Instant::now();
        let mut heartbeat_timer = interval(HEARTBEAT_INTERVAL);

        loop {
            tokio::select! {
                _ = heartbeat_timer.tick() => {

                    if last_heartbeat.elapsed() > CLIENT_TIMEOUT {
                        println!("Client heartbeat timeout");
                        break;
                    }

                    if session.ping(b"heartbeat").await.is_err() {
                        break;
                    }
                }

                msg = stream.next() => {
                    match msg {
                        Some(Ok(Message::Ping(bytes))) => {
                            last_heartbeat = Instant::now();

                            if session.pong(&bytes).await.is_err() {
                                break;
                            }
                        }

                        Some(Ok(Message::Pong(_))) => {
                            last_heartbeat = Instant::now();
                        }

                        Some(Ok(Message::Text(text))) => {
                            println!("Received: {}", text);
                        }

                        Some(Ok(Message::Binary(bytes))) => {
                            println!("Received binary: {} bytes", bytes.len());
                        }

                        Some(Ok(Message::Close(reason))) => {
                            let _ = session.close(reason).await;
                            break;
                        }

                        Some(Err(err)) => {
                            println!("WebSocket error: {}", err);
                            break;
                        }

                        None => {
                            break;
                        }

                        _ => {}
                    }
                }
            }
        }

        println!("WebSocket disconnected");
    });

    Ok(response)
}


fn add_hour_from_now() -> DateTime
{
    let dur = Duration::from_hours(1);
    let now = get_now();
    
    get_now()
}


#[derive(Debug, Serialize, Deserialize)]
struct UserInfo
{
    username: String,
    password_hashed: String,
    email: String,
    birth: String,

    #[serde(skip_serializing_if = "Option::is_none")]
    id: Option<ObjectId>,
}


#[derive(Debug, Deserialize)]
struct CreateUser {
    username: String,
    password_hashed: String,
    email: String,
    birth: String,
}


#[derive(Debug, Deserialize)]
struct GetUserQuery
{

}


#[derive(Debug, Serialize, Deserialize)]
struct ErrorMessage
{
    message: String,
}


#[derive(Serialize)]
struct Response {
    message: String,
}

struct AppState
{
    userinfo: UserInfo,
}


#[get("/")]
async fn index(
    // state: web::Data<Collection<State>>,
) -> impl Responder
{
    HttpResponse::Ok().body("Hello Test")
}

#[get("/blog/{uid}")]
async fn find_user(
    uid: web::Path<String>,
) -> impl Responder
{

    HttpResponse::Ok()
}


#[post("/registry")]
async fn registry(
    collection: web::Data<Collection<UserInfo>>,
    data: web::Json<CreateUser>
) -> impl Responder
{
    let user_data = data.into_inner();

    let user = UserInfo
    {
        id: None,
        username : user_data.username,
        email: user_data.email,
        birth: user_data.birth,
        password_hashed: user_data.password_hashed
    };

    if let Ok(result) = collection.insert_one(user).await
    {
        let id = result.inserted_id.as_object_id();

        return HttpResponse::Created()
            .content_type(ContentType::json())
            .json(
                json!({
                    "message": "Success",
                    "id": &id
                })
            );
    }

    HttpResponse::InternalServerError()
        .content_type(ContentType::json())
        .json(
            json!(
                {
                    "success": false,
                    "message": "error"
                }
            )
        )
}

#[derive(Parser)]
struct Args
{
    #[arg(short, long, default_value_t=String::from("release"))]
    mode: String,

    #[arg(short, long, default_value_t=3000)]
    port: u16,
}


fn get_now() -> bson::DateTime
{
    bson::datetime::DateTime::now()
}


#[actix_web::main]
async fn main() -> std::io::Result<()> {
    // 환경로그
    env_logger::Builder::new()
        .filter_level(log::LevelFilter::Info)
        .init();
    
    let run_args = Args::parse();

    let mode = run_args.mode;
    let host = if mode == "release" {"0.0.0.0"}
        else if mode == "test" {"localhost"}
        else {"127.0.0.1"};
    let port = run_args.port;
    let server = (host, port);

    // Alert => 기동 확인용
    info!("서버 기동중 mode = {mode}, host = {host}, port = {port}...");

    // init db
    let db = get_db().await.expect("Failed to connect to MongoDB");
    let _state = db.create_collection("state").await;
    
    // collections
    let state_collection = web::Data::new(db.collection::<State>("state"));
    let user_collection = web::Data::new(db.collection::<UserInfo>("user"));

    if let Ok(list) = db.list_collection_names().await
    {
        
    }
    

    HttpServer::new(move || {
        App::new()
            .app_data(db.clone())
            .app_data(user_collection.clone())
            .app_data(state_collection.clone())
            .service(registry)
            .service(find_user)
            .service(index)
            .route(
                "/ws", web::get().to(websocket)
            )
    })
    .bind(server)?
    .run()
    .await
}
