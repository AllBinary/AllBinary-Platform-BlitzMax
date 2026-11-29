' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.widgets.title
' juses

Type TitleData Extends JObject
    Field NAME:String
    Field TEXT:String
    Field VIEWNAMEKEY:String
    Field MAXLEN:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleData()
        Self.NAME = "TITLE_NAME"
        Self.TEXT = "TITLE_TEXT"
        Self.VIEWNAMEKEY = "Title"
        Self.MAXLEN = 255
    End Method
    

    Method jinit_TitleData:TitleData()
        Self.jfields_TitleData()
        Return Self
    End Method
End Type

Type TitleData_S
    Global jinst:TitleData_S
    Field instance:TitleData

    Function jc:TitleData_S()
        If jinst = Null Then
            jinst = New TitleData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TitleData.jinit_TitleData()
    End Method
    

    Function getInstance:TitleData()
        Return TitleData_S.jc().instance
    End Function
End Type

