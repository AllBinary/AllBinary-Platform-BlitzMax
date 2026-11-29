' Generated Code Do Not Modify
' package tags.admin
' juses StoreValidationTransformTag LogUtil LogConfigTypes LogConfigTypeFactory GLOBALS2 Exception AbResponseHandler JspTagException

Type DateRangeOrderHistoryTag Extends StoreValidationTransformTag
    ' logUtil is the field of StoreValidationTransformTag
    Field status_DateRangeOrderHistoryTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DateRangeOrderHistoryTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DateRangeOrderHistoryTag:DateRangeOrderHistoryTag()
        Self.jinit_StoreValidationTransformTag()
        Self.jfields_DateRangeOrderHistoryTag()
        Return Self
    End Method
    

    Method setStatus(value:String)
        Self.status_DateRangeOrderHistoryTag = value
    End Method
    

    Method doStartTag:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF("Tag Start", Self, Self.tagStrings_t.DO_START_TAG)
            End If
            Self.setName("Range Order History View")
            Self.setObjectFile("views.admin.orderhistory.DateRangeOrderHistoryView")
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                Else
                    Throw New Exception.jinit_Exception("No Such View Command: " + JR.str(Self.getCommand()))
                End If
                Return Super.doStartTag()
            End If
            Throw New Exception.jinit_Exception("Command Null")
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type DateRangeOrderHistoryTag_S
    Global jinst:DateRangeOrderHistoryTag_S

    Function jc:DateRangeOrderHistoryTag_S()
        If jinst = Null Then
            jinst = New DateRangeOrderHistoryTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

