' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.options
' juses LogUtil XmlOptionItemsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type XmlOptionItemsEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlOptionItemsEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_XmlOptionItemsEntityFactory:XmlOptionItemsEntityFactory()
        Self.jfields_XmlOptionItemsEntityFactory()
        Return Self
    End Method
    

    Method getXmlOptionItemsEntityInstance:XmlOptionItemsEntity()
        Try
            Return New XmlOptionItemsEntity.jinit_XmlOptionItemsEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type XmlOptionItemsEntityFactory_S
    Global jinst:XmlOptionItemsEntityFactory_S
    Field instance:XmlOptionItemsEntityFactory

    Function jc:XmlOptionItemsEntityFactory_S()
        If jinst = Null Then
            jinst = New XmlOptionItemsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New XmlOptionItemsEntityFactory.jinit_XmlOptionItemsEntityFactory()
    End Method
    

    Function getInstance:XmlOptionItemsEntityFactory()
        Return XmlOptionItemsEntityFactory_S.jc().instance
    End Function
End Type

