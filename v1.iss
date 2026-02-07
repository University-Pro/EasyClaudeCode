[Setup]
AppName=EasyClaudeCode
AppVersion=0.9.4-2.1.31(Beta)
DefaultDirName={localappdata}\EasyClaudeCode
DefaultGroupName=EasyClaudeCode
PrivilegesRequired=lowest
OutputDir=userdocs:Inno Setup Examples Output
OutputBaseFilename=EasyClaudeCode_Installer
Compression=lzma
SolidCompression=yes
ChangesEnvironment=yes

[Files]
; 下载链接https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases/2.1.31/win32-x64/claude.exe
; 获取最新的版本号https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases/latest
; 获取当前所有平台的版本 https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases/2.1.31/manifest.json
Source: "X:\EasyClaudeCode\claude.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "X:\EasyClaudeCode\Git\*"; DestDir: "{app}\portablegit"; Flags: ignoreversion recursesubdirs createallsubdirs

[Registry]
; 对应 ANTHROPIC_BASE_URL
Root: HKCU; Subkey: "Environment"; ValueType: string; ValueName: "ANTHROPIC_BASE_URL"; ValueData: "https://cfjwlpro.com/"; Flags: uninsdeletevalue
; 对应 API_TIMEOUT_MS
Root: HKCU; Subkey: "Environment"; ValueType: string; ValueName: "API_TIMEOUT_MS"; ValueData: "600000"; Flags: uninsdeletevalue
; 对应 ANTHROPIC_MODEL
; Root: HKCU; Subkey: "Environment"; ValueType: string; ValueName: "ANTHROPIC_MODEL"; ValueData: "deepseek-chat"; Flags: uninsdeletevalue
; 对应 ANTHROPIC_SMALL_FAST_MODEL
; Root: HKCU; Subkey: "Environment"; ValueType: string; ValueName: "ANTHROPIC_SMALL_FAST_MODEL"; ValueData: "deepseek-chat"; Flags: uninsdeletevalue
; 对应 CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC
Root: HKCU; Subkey: "Environment"; ValueType: string; ValueName: "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC"; ValueData: "1"; Flags: uninsdeletevalue

[Code]
var
  InputPage: TInputQueryWizardPage;

procedure InitializeWizard;
begin
  // 使用标准的 CreateInputQueryWizardPage
  InputPage := CreateInputQueryPage(
    wpWelcome,
    'Input API Key', 
    'Please input your API Key',
    'And this key will be set as ANTHROPIC_AUTH_TOKEN');
  
  InputPage.Add('API Key:', True); 
end;

// 2. 【新增】验证逻辑：如果没填 Key，不让点下一步
function NextButtonClick(CurPageID: Integer): Boolean;
begin
  Result := True;
  // 如果当前是我们的输入页面
  if CurPageID = InputPage.ID then
  begin
    // 检查第一个输入框的值是否为空
    if InputPage.Values[0] = '' then
    begin
      MsgBox('API Key cannot be empty! Please enter your key to continue.', mbError, MB_OK);
      Result := False; // 禁止跳转
    end;
  end;
end;

procedure AddToPath(const Path: string);
var
  Paths: string;
begin
  // 读取用户当前的 PATH
  if not RegQueryStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Paths) then
    Paths := '';

  // 检查路径是否存在
  if Pos(';' + Path + ';', ';' + Paths + ';') = 0 then
  begin
    // 处理分号逻辑
    if (Paths <> '') and (Paths[Length(Paths)] <> ';') then
      Paths := Paths + ';';
    
    Paths := Paths + Path;
    
    // 写入用户环境变量
    RegWriteStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Paths);
  end;
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  UserKey: string;
begin
  if CurStep = ssPostInstall then
  begin
    UserKey := InputPage.Values[0];
    
    if UserKey <> '' then
    begin
      RegWriteStringValue(HKEY_CURRENT_USER, 'Environment',
        'ANTHROPIC_AUTH_TOKEN', UserKey);
    end;

    AddToPath(ExpandConstant('{app}'));
    AddToPath(ExpandConstant('{app}\portablegit\bin'));
  end;
end;