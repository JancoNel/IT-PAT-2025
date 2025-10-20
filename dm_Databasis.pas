unit dm_Databasis;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  TdmLibre = class(TDataModule)
    connDatabase: TADOConnection;
    tbl_users: TADOTable;
    tbl_koverte: TADOTable;
    dsr_users: TDataSource;
    dsr_koverte: TDataSource;
    tbl_transaksies: TADOTable;
    dsr_transaksies: TDataSource;
    tbl_KOJ: TADOTable;
    tbl_KBJ: TADOTable;
    dsr_KOJ: TDataSource;
    dsr_KBJ: TDataSource;
    dsr_logs: TDataSource;
    tbl_logs: TADOTable;
    ADOQuery_Main: TADOQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmLibre: TdmLibre;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmLibre.DataModuleCreate(Sender: TObject);
begin

   dm_Databasis.dmLibre.connDatabase.Close;

  dm_Databasis.dmLibre.connDatabase.ConnectionString :=
    'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' +
    ExtractFilePath(ParamStr(0)) + 'dbLibre.mdb' +
    '; Persist Security Info=False';

  dm_Databasis.dmLibre.connDatabase.Open;



end;

end.
