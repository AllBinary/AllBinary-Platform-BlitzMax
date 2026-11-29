' Generated Code Do Not Modify
' package org.allbinary.data.tables.user
' juses LogUtil UserEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type UserEntityFactory Extends JObject
    

    Method jinit_UserEntityFactory:UserEntityFactory()
        Return Self
    End Method
End Type

Type UserEntityFactory_S
    Global jinst:UserEntityFactory_S

    Function jc:UserEntityFactory_S()
        If jinst = Null Then
            jinst = New UserEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:UserEntity()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return UserEntity(New UserEntity.jinit_UserEntity())
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "UserEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

