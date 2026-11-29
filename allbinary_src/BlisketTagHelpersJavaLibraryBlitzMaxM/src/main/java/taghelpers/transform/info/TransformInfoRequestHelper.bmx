' Generated Code Do Not Modify
' package taghelpers.transform.info
' juses ModifyTable LogUtil TransformInfoHttpInterface TransformInfoHttpStoreNoManipulation HashMap PageContext Exception TransformInfoEntityBuilder LogConfigTypes LogConfigTypeFactory BasicArrayList

Type TransformInfoRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field transformInfoInterface_TransformInfoRequestHelper:TransformInfoHttpInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoRequestHelper:TransformInfoRequestHelper(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_TransformInfoRequestHelper()
        Self.transformInfoInterface_TransformInfoRequestHelper = New TransformInfoHttpStoreNoManipulation.jinit_TransformInfoHttpStoreNoManipulation(propertiesHashMap, pageContext_l)
        Return Self
    End Method
    

    Method update:String()
        Try
            Local success:String = "Updated Successfully"
            Local hashMapData:HashMap = Self.transformInfoInterface_TransformInfoRequestHelper.toHashMap()
            TransformInfoEntityBuilder_S.getInstance().update(hashMapData)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update storefronts table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method insert:String()
        Try
            Local success:String = "Added TransformInfo Successfully"
            Local values:BasicArrayList = Self.transformInfoInterface_TransformInfoRequestHelper.toVector()
            TransformInfoEntityBuilder_S.getInstance().insert(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add storefronts table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "insert()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local success:String = "Delete Successfully"
            TransformInfoEntityBuilder_S.getInstance().delete_(String(Self.transformInfoInterface_TransformInfoRequestHelper.getKey()))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to delete storefronts table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type TransformInfoRequestHelper_S
    Global jinst:TransformInfoRequestHelper_S

    Function jc:TransformInfoRequestHelper_S()
        If jinst = Null Then
            jinst = New TransformInfoRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

