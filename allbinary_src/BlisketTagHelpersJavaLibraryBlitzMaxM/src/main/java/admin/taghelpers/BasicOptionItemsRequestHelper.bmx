' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil BasicItemData HttpServletRequest BasicArrayList HashMap PageContext BasicArrayListD BasicOptionItemData EntryData StdUtil Calendar JLong BasicOptionItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception StringMaker CommonSeps

Type BasicOptionItemsRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field request_BasicOptionItemsRequestHelper:HttpServletRequest
    Field id_BasicOptionItemsRequestHelper:String
    Field optionOneTitle_BasicOptionItemsRequestHelper:String
    Field defaultOptionItem_BasicOptionItemsRequestHelper:String
    Field defaultOptionValue_BasicOptionItemsRequestHelper:String
    Field optionItem_BasicOptionItemsRequestHelper:BasicArrayList
    Field optionValue_BasicOptionItemsRequestHelper:BasicArrayList
    Field timeEntered_BasicOptionItemsRequestHelper:String
    Field lastModified_BasicOptionItemsRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicOptionItemsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_BasicOptionItemsRequestHelper:BasicOptionItemsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_BasicOptionItemsRequestHelper()
        Self.request_BasicOptionItemsRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.optionItem_BasicOptionItemsRequestHelper = New BasicArrayListD.jinit_BasicArrayListD()
        Self.optionValue_BasicOptionItemsRequestHelper = New BasicArrayListD.jinit_BasicArrayListD()
        Self.id_BasicOptionItemsRequestHelper = Self.request_BasicOptionItemsRequestHelper.getParameter(Self.basicItemData_t.ID)
        Self.optionOneTitle_BasicOptionItemsRequestHelper = Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_TITLE)
        Self.defaultOptionItem_BasicOptionItemsRequestHelper = Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().DEFAULT_OPTION_ITEM)
        Self.defaultOptionValue_BasicOptionItemsRequestHelper = Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().DEFAULT_OPTION_VALUE)
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_ONE_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_ONE_VALUE))
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_TWO_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_TWO_VALUE))
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_THREE_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_THREE_VALUE))
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_FOUR_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_FOUR_VALUE))
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_FIVE_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_FIVE_VALUE))
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_SIX_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_SIX_VALUE))
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_SEVEN_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_SEVEN_VALUE))
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_EIGHT_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_EIGHT_VALUE))
        Self.optionItem_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_NINE_ITEM))
        Self.optionValue_BasicOptionItemsRequestHelper.add(Self.request_BasicOptionItemsRequestHelper.getParameter(BasicOptionItemData_S.jc().OPTION_ONE_NINE_VALUE))
        Self.timeEntered_BasicOptionItemsRequestHelper = Self.request_BasicOptionItemsRequestHelper.getParameter(EntryData_S.getInstance().TIMECREATED)
        Self.lastModified_BasicOptionItemsRequestHelper = Self.request_BasicOptionItemsRequestHelper.getParameter(EntryData_S.getInstance().LASTMODIFIED)
    End Method
    

    Method getHashMap:HashMap()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(Self.basicItemData_t.ID, Self.id_BasicOptionItemsRequestHelper)
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_ONE_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(0))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_ONE_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(0))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_TWO_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(1))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_TWO_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(1))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_THREE_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(2))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_THREE_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(2))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_FOUR_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(3))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_FOUR_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(3))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_FIVE_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(4))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_FIVE_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(4))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_SIX_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(5))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_SIX_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(5))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_SEVEN_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(6))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_SEVEN_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(6))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_EIGHT_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(7))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_EIGHT_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(7))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_NINE_ITEM, Self.optionItem_BasicOptionItemsRequestHelper.get(8))
        values.put(BasicOptionItemData_S.jc().OPTION_ONE_NINE_VALUE, Self.optionValue_BasicOptionItemsRequestHelper.get(8))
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
            values.add(Self.id_BasicOptionItemsRequestHelper)
            Local size:Int = Self.optionValue_BasicOptionItemsRequestHelper.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                values.add(Self.optionValue_BasicOptionItemsRequestHelper.get(index))
                values.add(Self.optionItem_BasicOptionItemsRequestHelper.get(index))
                    index :+ 1
                Wend
            End If
            values.add(time)
            values.add(time)
            BasicOptionItemsEntityFactory_S.getInstance().getBasicOptionItemsEntityInstance().insert(values)
            Local success:String = ("Successfully inserted " + Self.id_BasicOptionItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = ("Failed to insert " + Self.id_BasicOptionItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "inserts()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            BasicOptionItemsEntityFactory_S.getInstance().getBasicOptionItemsEntityInstance().delete_(Self.id_BasicOptionItemsRequestHelper)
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
            Local success:String = "Update Pricing Successful"
            Local values:HashMap = Self.getHashMap()
            BasicOptionItemsEntityFactory_S.getInstance().getBasicOptionItemsEntityInstance().update(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.id_BasicOptionItemsRequestHelper).append(CommonSeps_S.getInstance().SPACE).append(success).toString(), Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update: " + Self.id_BasicOptionItemsRequestHelper
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type BasicOptionItemsRequestHelper_S
    Global jinst:BasicOptionItemsRequestHelper_S

    Function jc:BasicOptionItemsRequestHelper_S()
        If jinst = Null Then
            jinst = New BasicOptionItemsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

