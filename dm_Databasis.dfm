object dmLibre: TdmLibre
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object connDatabase: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=C:\Users\IT11-Janco' +
      '\OneDrive - Ho'#235'rskool Centurion\PAT\Program\dbLibre.mdb;Persist ' +
      'Security Info=False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 288
    Top = 16
  end
  object tbl_users: TADOTable
    Active = True
    Connection = connDatabase
    CursorType = ctStatic
    TableName = 'tbl_users'
    Left = 288
    Top = 80
  end
  object tbl_koverte: TADOTable
    Active = True
    Connection = connDatabase
    CursorType = ctStatic
    TableName = 'tbl_koverte'
    Left = 360
    Top = 80
  end
  object dsr_users: TDataSource
    DataSet = tbl_users
    Left = 288
    Top = 144
  end
  object dsr_koverte: TDataSource
    DataSet = tbl_koverte
    Left = 360
    Top = 144
  end
  object tbl_transaksies: TADOTable
    Active = True
    Connection = connDatabase
    CursorType = ctStatic
    TableName = 'tbl_transaksies'
    Left = 208
    Top = 80
  end
  object dsr_transaksies: TDataSource
    DataSet = tbl_transaksies
    Left = 208
    Top = 144
  end
  object tbl_KOJ: TADOTable
    Active = True
    Connection = connDatabase
    CursorType = ctStatic
    TableName = 'tbl_KOJ'
    Left = 496
    Top = 248
  end
  object tbl_KBJ: TADOTable
    Active = True
    Connection = connDatabase
    CursorType = ctStatic
    TableName = 'tbl_KBJ'
    Left = 560
    Top = 248
  end
  object dsr_KOJ: TDataSource
    DataSet = tbl_KOJ
    Left = 496
    Top = 312
  end
  object dsr_KBJ: TDataSource
    DataSet = tbl_KBJ
    Left = 560
    Top = 312
  end
  object dsr_logs: TDataSource
    DataSet = tbl_logs
    Left = 160
    Top = 360
  end
  object tbl_logs: TADOTable
    Active = True
    Connection = connDatabase
    CursorType = ctStatic
    TableName = 'tbl_logs'
    Left = 160
    Top = 288
  end
  object ADOQuery_Main: TADOQuery
    Connection = connDatabase
    Parameters = <>
    Left = 336
    Top = 320
  end
end
