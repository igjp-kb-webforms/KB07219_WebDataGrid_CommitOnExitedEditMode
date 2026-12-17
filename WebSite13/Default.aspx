<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" %>

<%@ Register Assembly="Infragistics45.Web.v21.1, Version=21.1.20211.2, Culture=neutral, PublicKeyToken=7dd5c3163f2cd0cb" namespace="Infragistics.Web.UI.GridControls" tagprefix="ig" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <script type="text/javascript" id="igClientScript">
<!--

function WebDataGrid1_CellEditing_ExitedEditMode(sender, eventArgs)
{
    var grid = sender;
    grid.get_behaviors().get_editingCore().commit();
}// -->
</script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <ig:WebDataGrid ID="WebDataGrid1" runat="server" Height="350px" Width="400px"
            DataKeyFields="ID" AutoGenerateColumns="false">
            <Columns>
                <ig:BoundDataField DataFieldName="ID" Key="ID">
                    <Header Text="ID">
                    </Header>
                </ig:BoundDataField>
                <ig:BoundDataField DataFieldName="Name" Key="Name">
                    <Header Text="Name">
                    </Header>
                </ig:BoundDataField>
                <ig:BoundDataField DataFieldName="Age" Key="Age">
                    <Header Text="Age">
                    </Header>
                </ig:BoundDataField>
                <ig:BoundDataField DataFieldName="HomeTown" Key="HomeTown">
                    <Header Text="HomeTown">
                    </Header>
                </ig:BoundDataField>
            </Columns>
            <Behaviors>
                <%--Activation 機能を利用すると、セル編集後にアクティブな行を変更する（例：他の行をクリックする）と、自動的にサーバー側イベントが発生します。--%>
                <%--<ig:Activation ></ig:Activation>--%>
                <ig:EditingCore>
                    <Behaviors>
                        <ig:CellEditing>
                            <CellEditingClientEvents ExitedEditMode="WebDataGrid1_CellEditing_ExitedEditMode" />
                        </ig:CellEditing>
                    </Behaviors>
                </ig:EditingCore>
            </Behaviors>
        </ig:WebDataGrid>
    </form>
</body>
</html>
