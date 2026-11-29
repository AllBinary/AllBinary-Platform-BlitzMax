' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer
' juses

Type TransformTemplateCustomizerData Extends JObject
    

    Method jinit_TransformTemplateCustomizerData:TransformTemplateCustomizerData()
        Return Self
    End Method
End Type

Type TransformTemplateCustomizerData_S
    Global jinst:TransformTemplateCustomizerData_S
    Field NAME:String

    Function jc:TransformTemplateCustomizerData_S()
        If jinst = Null Then
            jinst = New TransformTemplateCustomizerData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "TEMPLATE_CUSTOMIZER_NAME"
    End Method
End Type

