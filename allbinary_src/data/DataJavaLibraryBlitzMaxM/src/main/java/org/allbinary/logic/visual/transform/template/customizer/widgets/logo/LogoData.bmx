' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
' juses

Type LogoData Extends JObject
    Field NAME:String
    Field IMAGEPATH:String
    Field IMAGEFILENAME:String
    Field IMAGE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogoData()
        Self.NAME = "LOGO_NAME"
        Self.IMAGEPATH = "LOGO_IMAGE_PATH"
        Self.IMAGEFILENAME = "LOGO_IMAGE_FILE_NAME"
        Self.IMAGE = "LOGO_IMAGE"
    End Method
    

    Method jinit_LogoData:LogoData()
        Self.jfields_LogoData()
        Return Self
    End Method
End Type

Type LogoData_S
    Global jinst:LogoData_S
    Field instance:LogoData

    Function jc:LogoData_S()
        If jinst = Null Then
            jinst = New LogoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogoData.jinit_LogoData()
    End Method
    

    Function getInstance:LogoData()
        Return LogoData_S.jc().instance
    End Function
End Type

