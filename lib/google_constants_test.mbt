///|
/// Google定数定義のテスト
test "auth_url is correctly defined" {
  assert_eq(
    @lib.auth_url.to_string(),
    "https://accounts.google.com/o/oauth2/v2/auth",
  )
}

///|
test "token_url is correctly defined" {
  assert_eq(@lib.token_url.to_string(), "https://oauth2.googleapis.com/token")
}

///|
test "revoke_url is correctly defined" {
  assert_eq(@lib.revoke_url, "https://oauth2.googleapis.com/revoke")
}

///|
test "userinfo_url is correctly defined" {
  assert_eq(@lib.userinfo_url, "https://www.googleapis.com/oauth2/v2/userinfo")
}

///|
test "scope_userinfo_email is defined" {
  assert_eq(
    @lib.scope_userinfo_email.to_string(),
    "https://www.googleapis.com/auth/userinfo.email",
  )
}

///|
test "scope_userinfo_profile is defined" {
  assert_eq(
    @lib.scope_userinfo_profile.to_string(),
    "https://www.googleapis.com/auth/userinfo.profile",
  )
}

///|
test "scope_drive is defined" {
  assert_eq(
    @lib.scope_drive.to_string(),
    "https://www.googleapis.com/auth/drive",
  )
}

///|
test "scope_drive_readonly is defined" {
  assert_eq(
    @lib.scope_drive_readonly.to_string(),
    "https://www.googleapis.com/auth/drive.readonly",
  )
}

///|
test "scope_gmail_readonly is defined" {
  assert_eq(
    @lib.scope_gmail_readonly.to_string(),
    "https://www.googleapis.com/auth/gmail.readonly",
  )
}

///|
test "scope_gmail_send is defined" {
  assert_eq(
    @lib.scope_gmail_send.to_string(),
    "https://www.googleapis.com/auth/gmail.send",
  )
}

///|
test "scope_calendar is defined" {
  assert_eq(
    @lib.scope_calendar.to_string(),
    "https://www.googleapis.com/auth/calendar",
  )
}

///|
test "basic_scopes returns email and profile" {
  let scopes = @lib.basic_scopes()
  assert_eq(scopes.length(), 2)
  assert_eq(
    scopes[0].to_string(),
    "https://www.googleapis.com/auth/userinfo.email",
  )
  assert_eq(
    scopes[1].to_string(),
    "https://www.googleapis.com/auth/userinfo.profile",
  )
}

///|
test "drive_scopes returns drive scope" {
  let scopes = @lib.drive_scopes()
  assert_eq(scopes.length(), 1)
  assert_eq(scopes[0].to_string(), "https://www.googleapis.com/auth/drive")
}

///|
test "gmail_scopes returns gmail scopes" {
  let scopes = @lib.gmail_scopes()
  assert_eq(scopes.length(), 2)
  assert_eq(
    scopes[0].to_string(),
    "https://www.googleapis.com/auth/gmail.readonly",
  )
  assert_eq(scopes[1].to_string(), "https://www.googleapis.com/auth/gmail.send")
}

///|
test "calendar_scopes returns calendar scope" {
  let scopes = @lib.calendar_scopes()
  assert_eq(scopes.length(), 1)
  assert_eq(scopes[0].to_string(), "https://www.googleapis.com/auth/calendar")
}
