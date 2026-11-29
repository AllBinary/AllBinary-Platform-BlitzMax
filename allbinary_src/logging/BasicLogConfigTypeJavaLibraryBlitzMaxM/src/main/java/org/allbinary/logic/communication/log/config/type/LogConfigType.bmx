' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses

Type LogConfigType Extends JObject
    Field name_LogConfigType:String
    Field description_LogConfigType:String
    

    Method jinit_LogConfigType:LogConfigType(name:String, description:String)
        Self.name_LogConfigType = name
        Self.description_LogConfigType = description
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_LogConfigType
    End Method
    

    Method getDescription:String()
        Return Self.description_LogConfigType
    End Method
    

    Method setName(value:String)
        Self.name_LogConfigType = value
    End Method
    

    Method setDescription(value:String)
        Self.description_LogConfigType = value
    End Method
End Type

Type LogConfigType_S
    Global jinst:LogConfigType_S

    Function jc:LogConfigType_S()
        If jinst = Null Then
            jinst = New LogConfigType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

