' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses Exception

Type TransformInfoProperties Extends JObject
    Field name_TransformInfoProperties:String
    Field label_TransformInfoProperties:String
    Field description_TransformInfoProperties:String
    Field objectFileName_TransformInfoProperties:String
    Field objectConfigFileName_TransformInfoProperties:String
    Field templateFileName_TransformInfoProperties:String
    

    Method jinit_TransformInfoProperties:TransformInfoProperties(name:String, label:String, description:String, objectFileName:String, objectConfigFileName:String, templateFileName:String)
        Self.name_TransformInfoProperties = name
        Self.label_TransformInfoProperties = label
        Self.description_TransformInfoProperties = description
        Self.objectFileName_TransformInfoProperties = objectFileName
        Self.templateFileName_TransformInfoProperties = templateFileName
        Self.objectConfigFileName_TransformInfoProperties = objectConfigFileName
        Return Self
    End Method
    

    Method setName(value:String)
        Self.name_TransformInfoProperties = value
    End Method
    

    Method setDescription(value:String)
        Self.description_TransformInfoProperties = value
    End Method
    

    Method setViewFile(value:String)
        Self.objectFileName_TransformInfoProperties = value
    End Method
    

    Method setTemplateFile(value:String)
        Self.templateFileName_TransformInfoProperties = value
    End Method
    

    Method setObjectConfigFile(value:String)
        Self.objectConfigFileName_TransformInfoProperties = value
    End Method
    

    Method getName:String()
        Return Self.name_TransformInfoProperties
    End Method
    

    Method getLabel:String()
        Return Self.label_TransformInfoProperties
    End Method
    

    Method getDescription:String()
        Return Self.description_TransformInfoProperties
    End Method
    

    Method getViewFile:String()
        Return Self.objectFileName_TransformInfoProperties
    End Method
    

    Method getTemplateFile:String()
        Return Self.templateFileName_TransformInfoProperties
    End Method
    

    Method getObjectConfigFile:String()
        Return Self.objectConfigFileName_TransformInfoProperties
    End Method
End Type

Type TransformInfoProperties_S
    Global jinst:TransformInfoProperties_S

    Function jc:TransformInfoProperties_S()
        If jinst = Null Then
            jinst = New TransformInfoProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

