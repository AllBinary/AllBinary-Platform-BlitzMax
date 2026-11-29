' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.template
' juses

Type TransformInfoTemplateData Extends JObject
    Field UNCRYPTED_EXTENSION:String
    Field ENCRYPTED_EXTENSION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoTemplateData()
        Self.UNCRYPTED_EXTENSION = "xsl"
        Self.ENCRYPTED_EXTENSION = "abv"
    End Method
    

    Method jinit_TransformInfoTemplateData:TransformInfoTemplateData()
        Self.jfields_TransformInfoTemplateData()
        Return Self
    End Method
End Type

Type TransformInfoTemplateData_S
    Global jinst:TransformInfoTemplateData_S
    Field instance:TransformInfoTemplateData

    Function jc:TransformInfoTemplateData_S()
        If jinst = Null Then
            jinst = New TransformInfoTemplateData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoTemplateData.jinit_TransformInfoTemplateData()
    End Method
    

    Function getInstance:TransformInfoTemplateData()
        Return TransformInfoTemplateData_S.jc().instance
    End Function
End Type

