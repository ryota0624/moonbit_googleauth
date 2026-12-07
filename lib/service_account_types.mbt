///|
/// Service Account 共通型定義
///

///|
/// Google Service Account の認証情報
pub struct ServiceAccountCredentials {
  type_ : String
  project_id : String
  private_key_id : String
  private_key : String
  client_email : String
  client_id : String
  auth_uri : String
  token_uri : String
  auth_provider_x509_cert_url : String?
  client_x509_cert_url : String?
}

///|
/// gcloud auth application-default login で生成される認証情報
pub struct AuthorizedUserCredentials {
  type_ : String
  client_id : String
  client_secret : String
  refresh_token : String
}

///|
/// Metadata Server 設定
pub struct MetadataServerConfig {
  base_url : String
  timeout_ms : Int32
}

///|
/// エラー型定義
///

///|
/// Application Default Credentials (ADC) 関連エラー
#derive(Debug, Eq)
pub enum AdcError {
  EnvironmentVariableNotSet
  InvalidJson(String)
  MissingField(String)
  IoCCError(String)
  WellKnownLocationNotFound
}

///|
pub impl Show for AdcError with fn output(self, logger) {
  match self {
    EnvironmentVariableNotSet =>
      logger.write_string("EnvironmentVariableNotSet")
    InvalidJson(msg) => logger.write_string("InvalidJson: \{msg}")
    MissingField(field) => logger.write_string("MissingField: \{field}")
    IoCCError(msg) => logger.write_string("IoCCError: \{msg}")
    WellKnownLocationNotFound =>
      logger.write_string("WellKnownLocationNotFound")
  }
}

///|
/// Metadata Server 関連エラー
pub enum MetadataError {
  MetadataServerUnavailable
}

///|
/// Client Credentials 関連エラー
pub enum ClientCredentialsError {
  TokenExchangeFailed(String)
}

///|
/// 認証タイプ
pub enum AuthCredentialsType {
  ServiceAccount
  AuthorizedUser
  MetadataServer
}

///|
/// 統合認証エラー型
pub enum AuthenticationError {
  NoValidCredentials
  MetadataServerError(String)
  InvalidCredentials(String)
}

///|
/// Token Storage 関連エラー
pub enum TokenStorageError {
  StorageNotAvailable(String)
  DeserializationError(String)
  NotFound
}
