' Generated Code Do Not Modify
' package admin.taghelpers
' juses LogUtil PageContext RequestMapInterface BasicArrayList InventoryItemViewParentTagHelper HelperTag Exception StringMaker CommonStrings LogConfigTypes LogConfigTypeFactory CommonSeps HashMap GLOBALS2 StringValidationUtil

Type MultipartRequestParamForwardHelper Extends JObject
    Field logUtil_t:LogUtil
    Field pageContext_MultipartRequestParamForwardHelper_t:PageContext
    Field requestMapInterface_MultipartRequestParamForwardHelper_t:RequestMapInterface
    Field page_MultipartRequestParamForwardHelper:String
    Field command_MultipartRequestParamForwardHelper:String
    Field paramVector_MultipartRequestParamForwardHelper:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MultipartRequestParamForwardHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_MultipartRequestParamForwardHelper:MultipartRequestParamForwardHelper(parentHelperTag:HelperTag, page:String, command:String, paramVector:BasicArrayList, pageContext_l:PageContext)
        Self.jfields_MultipartRequestParamForwardHelper()
        Self.pageContext_MultipartRequestParamForwardHelper_t = pageContext_l
        Self.page_MultipartRequestParamForwardHelper = page
        Self.command_MultipartRequestParamForwardHelper = command
        Self.paramVector_MultipartRequestParamForwardHelper = paramVector
        Self.requestMapInterface_MultipartRequestParamForwardHelper_t = InventoryItemViewParentTagHelper_S.getInstance().getRequestMapInterface(parentHelperTag)
        Return Self
    End Method
    

    Method forward()
        Try
            If Self.shouldForward() Then
                Local params:String = Self.getParams()
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append(Self.page_MultipartRequestParamForwardHelper)
                stringBuffer.append(params)
                Self.pageContext_MultipartRequestParamForwardHelper_t.forward(stringBuffer.toString())
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "forward()", e)
            End If
        End Try
    End Method
    

    Method getParams:String()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local AMP:String = commonSeps_l.AMPERSAND
        Local QUESTION:String = commonSeps_l.QUESTION
        Local EQUALS:String = commonSeps_l.EQUALS
        Local hashMap_l:HashMap = Self.requestMapInterface_MultipartRequestParamForwardHelper_t.getRequestHashMap()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = Self.paramVector_MultipartRequestParamForwardHelper.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local key:String = String(Self.paramVector_MultipartRequestParamForwardHelper.get(index))
            Local value:String = String(hashMap_l.get(key))
            If index <> 0 Then
                stringBuffer.append(AMP)
            Else
                stringBuffer.append(QUESTION)
            End If
            stringBuffer.append(key)
            stringBuffer.append(EQUALS)
            stringBuffer.append(value)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
    

    Method shouldForward:Int()
        Local hashMap_l:HashMap = Self.requestMapInterface_MultipartRequestParamForwardHelper_t.getRequestHashMap()
        Local requestCommand:String = String(hashMap_l.get(GLOBALS2_S.jc().ADMINCOMMAND))
        If StringValidationUtil_S.getInstance().isEmpty(Self.command_MultipartRequestParamForwardHelper) Or ((Not StringValidationUtil_S.getInstance().isEmpty(requestCommand)) And ((Self.command_MultipartRequestParamForwardHelper).Compare(requestCommand) = 0)) Then
            Return True
        End If
        Return False
    End Method
End Type

Type MultipartRequestParamForwardHelper_S
    Global jinst:MultipartRequestParamForwardHelper_S

    Function jc:MultipartRequestParamForwardHelper_S()
        If jinst = Null Then
            jinst = New MultipartRequestParamForwardHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

