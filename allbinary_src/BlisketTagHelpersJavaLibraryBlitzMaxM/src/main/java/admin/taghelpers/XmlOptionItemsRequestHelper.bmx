' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil BasicItemData HttpServletRequest HashMap PageContext XmlOptionItemData EntryData StdUtil Calendar JLong BasicArrayListD BasicArrayList XmlOptionItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception StringMaker CommonSeps

Type XmlOptionItemsRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field request_XmlOptionItemsRequestHelper:HttpServletRequest
    Field id_XmlOptionItemsRequestHelper:String
    Field xmlFileStatus_XmlOptionItemsRequestHelper:String
    Field optionXmlFile_XmlOptionItemsRequestHelper:String
    Field timeEntered_XmlOptionItemsRequestHelper:String
    Field lastModified_XmlOptionItemsRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlOptionItemsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_XmlOptionItemsRequestHelper:XmlOptionItemsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_XmlOptionItemsRequestHelper()
        Self.request_XmlOptionItemsRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_XmlOptionItemsRequestHelper = Self.request_XmlOptionItemsRequestHelper.getParameter(Self.basicItemData_t.ID)
        Self.xmlFileStatus_XmlOptionItemsRequestHelper = Self.request_XmlOptionItemsRequestHelper.getParameter(XmlOptionItemData_S.jc().XML_FILE_STATUS)
        Self.optionXmlFile_XmlOptionItemsRequestHelper = Self.request_XmlOptionItemsRequestHelper.getParameter(XmlOptionItemData_S.jc().OPTION_XML_FILE)
        Self.timeEntered_XmlOptionItemsRequestHelper = Self.request_XmlOptionItemsRequestHelper.getParameter(EntryData_S.getInstance().TIMECREATED)
        Self.lastModified_XmlOptionItemsRequestHelper = Self.request_XmlOptionItemsRequestHelper.getParameter(EntryData_S.getInstance().LASTMODIFIED)
    End Method
    

    Method getHashMap:HashMap()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(Self.basicItemData_t.ID, Self.id_XmlOptionItemsRequestHelper)
        values.put(XmlOptionItemData_S.jc().XML_FILE_STATUS, Self.xmlFileStatus_XmlOptionItemsRequestHelper)
        values.put(XmlOptionItemData_S.jc().OPTION_XML_FILE, Self.optionXmlFile_XmlOptionItemsRequestHelper)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        values.put(EntryData_S.getInstance().LASTMODIFIED, time)
        Return values
    End Method
    

    Method insert:String()
        Try
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            values.add(Self.id_XmlOptionItemsRequestHelper)
            values.add(Self.xmlFileStatus_XmlOptionItemsRequestHelper)
            values.add(Self.optionXmlFile_XmlOptionItemsRequestHelper)
            values.add(time)
            values.add(time)
            XmlOptionItemsEntityFactory_S.getInstance().getXmlOptionItemsEntityInstance().insert(values)
            Local success:String = ("Successfully inserted " + Self.id_XmlOptionItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = ("Failed to insert " + Self.id_XmlOptionItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "inserts()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            XmlOptionItemsEntityFactory_S.getInstance().getXmlOptionItemsEntityInstance().delete_(Self.id_XmlOptionItemsRequestHelper)
            Local success:String = "Successfully deleted"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to delete"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local success:String = "Update Successful"
            Local values:HashMap = Self.getHashMap()
            XmlOptionItemsEntityFactory_S.getInstance().getXmlOptionItemsEntityInstance().update(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.id_XmlOptionItemsRequestHelper).append(CommonSeps_S.getInstance().SPACE).append(success).toString(), Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update: " + Self.id_XmlOptionItemsRequestHelper
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type XmlOptionItemsRequestHelper_S
    Global jinst:XmlOptionItemsRequestHelper_S

    Function jc:XmlOptionItemsRequestHelper_S()
        If jinst = Null Then
            jinst = New XmlOptionItemsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

