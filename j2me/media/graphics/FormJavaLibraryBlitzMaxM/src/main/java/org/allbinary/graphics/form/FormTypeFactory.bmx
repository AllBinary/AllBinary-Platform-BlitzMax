' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses FormType StringUtil DisplayInfoSingleton

Type FormTypeFactory Extends JObject
    Field UNK:String
    Field NULL_FORM_TYPE:FormType
    Field TEMP_HORIZONTAL_FORM:FormType
    Field HORIZONTAL_FORM:FormType
    Field VERTICAL_CENTER_FORM:FormType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FormTypeFactory()
        Self.UNK = "Unknown FormType"
        Self.NULL_FORM_TYPE = New FormType.jinit_FormType(StringUtil_S.getInstance().NULL_STRING)
        Self.TEMP_HORIZONTAL_FORM = New FormType.jinit_FormType("TempHorizontal")
        Self.HORIZONTAL_FORM = New FormType.jinit_FormType("Horizontal")
        Self.VERTICAL_CENTER_FORM = New FormType.jinit_FormType("Vertical")
    End Method

    Method jinit_FormTypeFactory:FormTypeFactory()
        Self.jfields_FormTypeFactory()
        Return Self
    End Method
    

    Method getFormType:FormType()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local formType_l:FormType
        If displayInfo.isPortrait() Then
            formType_l = Self.VERTICAL_CENTER_FORM
        Else
            formType_l = Self.HORIZONTAL_FORM
        End If
        Return formType_l
    End Method
End Type

Type FormTypeFactory_S
    Global jinst:FormTypeFactory_S
    Field instance:FormTypeFactory

    Function jc:FormTypeFactory_S()
        If jinst = Null Then
            jinst = New FormTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FormTypeFactory.jinit_FormTypeFactory()
    End Method
    

    Function getInstance:FormTypeFactory()
        Return FormTypeFactory_S.jc().instance
    End Function
End Type

