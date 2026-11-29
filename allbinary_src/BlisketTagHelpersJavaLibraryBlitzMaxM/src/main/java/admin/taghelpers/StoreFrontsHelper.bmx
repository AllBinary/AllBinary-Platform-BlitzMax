' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil Portion HashMap PageContext StoreFrontsEntityFactory LogConfigTypes LogConfigTypeFactory Exception AbSqlTableUtil CommonPhoneStrings CommonSeps BasicArrayList HtmlSelect StringUtil StoreFrontData

Type StoreFrontsHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field portion_StoreFrontsHelper_t:Portion
    Field commonPhoneStrings_StoreFrontsHelper_t:CommonPhoneStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontsHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonPhoneStrings_StoreFrontsHelper_t = CommonPhoneStrings_S.getInstance()
    End Method
    

    Method jinit_StoreFrontsHelper:StoreFrontsHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_StoreFrontsHelper()
        Self.portion_StoreFrontsHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method drop:String()
        Try
            Local success:String = StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance().dropTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, Self.commonStrings_t.DROP)
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to drop storefronts table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Local success:String = StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance().createTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "create()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to create new storefronts table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "create()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method restore:String()
        Try
            Local success:String = "Restore Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance(), Self.portion_StoreFrontsHelper_t)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "restore()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to restore backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "restore()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method backup:String()
        Try
            Local success:String = "Restore Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "backup()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to make backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "backup()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method generateSelect:String()
        Try
            Local success:String = CommonSeps_S.getInstance().SPACE
            Local storeNamesVector:BasicArrayList = StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance().getStoreFrontNames()
            Local storeSelect:HtmlSelect = New HtmlSelect.jinit_HtmlSelect(StringUtil_S.getInstance().EMPTY_STRING, Self.commonPhoneStrings_StoreFrontsHelper_t.ONE, StoreFrontData_S.getInstance().SELECTSTORENAME, StringUtil_S.getInstance().EMPTY_STRING)
            storeSelect.addAttribute(StoreFrontsHelper_S.jc().CLASS, StoreFrontsHelper_S.jc().TEXT)
            Local size:Int = storeNamesVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local storeName:String = String(storeNamesVector.get(index))
                storeSelect.addOption(storeName)
                    index :+ 1
                Wend
            End If
            success :+ JR.str(storeSelect)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "generateSelect()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to generate storefronts select"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "generateSelect()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type StoreFrontsHelper_S
    Global jinst:StoreFrontsHelper_S
    Field CLASS:String
    Field TEXT:String

    Function jc:StoreFrontsHelper_S()
        If jinst = Null Then
            jinst = New StoreFrontsHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASS = "class"
        Self.TEXT = "text"
    End Method
End Type

