' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer
' juses

Type TransformTemplateCustomizersData Extends JObject
    

    Method jinit_TransformTemplateCustomizersData:TransformTemplateCustomizersData()
        Return Self
    End Method
End Type

Type TransformTemplateCustomizersData_S
    Global jinst:TransformTemplateCustomizersData_S
    Field NAME:String

    Function jc:TransformTemplateCustomizersData_S()
        If jinst = Null Then
            jinst = New TransformTemplateCustomizersData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "TEMPLATE_CUSTOMIZERS_NAME"
    End Method
End Type

