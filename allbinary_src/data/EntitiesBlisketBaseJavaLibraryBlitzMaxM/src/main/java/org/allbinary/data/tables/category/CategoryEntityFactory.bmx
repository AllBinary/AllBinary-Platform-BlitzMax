' Generated Code Do Not Modify
' package org.allbinary.data.tables.category
' juses LogUtil CategoryEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type CategoryEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryEntityFactory:CategoryEntityFactory()
        Self.jfields_CategoryEntityFactory()
        Return Self
    End Method
    

    Method getCategoryEntityInstance:CategoryEntity()
        Try
            Return New CategoryEntity.jinit_CategoryEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getCategoryEntityInstance()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type CategoryEntityFactory_S
    Global jinst:CategoryEntityFactory_S
    Field instance:CategoryEntityFactory

    Function jc:CategoryEntityFactory_S()
        If jinst = Null Then
            jinst = New CategoryEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CategoryEntityFactory.jinit_CategoryEntityFactory()
    End Method
    

    Function getInstance:CategoryEntityFactory()
        Return CategoryEntityFactory_S.jc().instance
    End Function
End Type

