' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses LogUtil BasicArrayListD BasicArrayList

Type LogConfigType Extends JObject
    Field logUtil_t:LogUtil
    Field name_LogConfigType:String
    Field description_LogConfigType:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogConfigType()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LogConfigType:LogConfigType(name:String, description:String)
        Self.jfields_LogConfigType()
        Self.name_LogConfigType = name
        Self.description_LogConfigType = description
        LogConfigType_S.jc().availableLogConfigTypes.add(Self)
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
    Field availableLogConfigTypes:BasicArrayList

    Function jc:LogConfigType_S()
        If jinst = Null Then
            jinst = New LogConfigType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.availableLogConfigTypes = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
End Type

