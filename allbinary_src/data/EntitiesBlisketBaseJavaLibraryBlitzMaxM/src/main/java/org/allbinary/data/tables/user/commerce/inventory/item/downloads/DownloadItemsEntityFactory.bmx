' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.downloads
' juses LogUtil DownloadItemsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type DownloadItemsEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownloadItemsEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DownloadItemsEntityFactory:DownloadItemsEntityFactory()
        Self.jfields_DownloadItemsEntityFactory()
        Return Self
    End Method
    

    Method getDownloadItemsEntityInstance:DownloadItemsEntity()
        Try
            Return New DownloadItemsEntity.jinit_DownloadItemsEntity()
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

Type DownloadItemsEntityFactory_S
    Global jinst:DownloadItemsEntityFactory_S
    Field instance:DownloadItemsEntityFactory

    Function jc:DownloadItemsEntityFactory_S()
        If jinst = Null Then
            jinst = New DownloadItemsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DownloadItemsEntityFactory.jinit_DownloadItemsEntityFactory()
    End Method
    

    Function getInstance:DownloadItemsEntityFactory()
        Return DownloadItemsEntityFactory_S.jc().instance
    End Function
End Type

