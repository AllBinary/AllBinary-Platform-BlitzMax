' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.table
' juses CommonStrings

Type HtmlTableData Extends JObject
    Field LEFT:String
    Field RIGHT:String
    Field NONE:String
    Field TOP:String
    Field BOTTOM:String
    Field TOPBOT:String
    Field SIDES:String
    Field ALL:String
    Field BORDERED:String
    Field BASIC:String
    Field ROWS:String
    Field FRAMES:String[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlTableData()
        Self.LEFT = CommonStrings_S.getInstance().LEFT
        Self.RIGHT = CommonStrings_S.getInstance().RIGHT
        Self.NONE = "none"
        Self.TOP = "top"
        Self.BOTTOM = "bottom"
        Self.TOPBOT = "topbot"
        Self.SIDES = "sides"
        Self.ALL = "all"
        Self.BORDERED = "border"
        Self.BASIC = "basic"
        Self.ROWS = "rows"
        Self.FRAMES = [String(Self.NONE), String(Self.TOP), String(Self.BOTTOM), String(Self.TOPBOT), String(Self.SIDES), String(Self.ALL), String(Self.BORDERED)]
    End Method

    Method jinit_HtmlTableData:HtmlTableData()
        Self.jfields_HtmlTableData()
        Return Self
    End Method
End Type

Type HtmlTableData_S
    Global jinst:HtmlTableData_S
    Field instance:HtmlTableData

    Function jc:HtmlTableData_S()
        If jinst = Null Then
            jinst = New HtmlTableData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HtmlTableData.jinit_HtmlTableData()
    End Method
    

    Function getInstance:HtmlTableData()
        Return HtmlTableData_S.jc().instance
    End Function
End Type

