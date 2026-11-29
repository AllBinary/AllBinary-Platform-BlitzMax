' Generated Code Do Not Modify
' package taghelpers
' juses LogUtil InventoryHelper LogConfigTypes LogConfigTypeFactory CommonStrings Exception HashMap PageContext LicensingException

Type InventoryHelperFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InventoryHelperFactory:InventoryHelperFactory()
        Self.jfields_InventoryHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New InventoryHelper.jinit_InventoryHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type InventoryHelperFactory_S
    Global jinst:InventoryHelperFactory_S

    Function jc:InventoryHelperFactory_S()
        If jinst = Null Then
            jinst = New InventoryHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

