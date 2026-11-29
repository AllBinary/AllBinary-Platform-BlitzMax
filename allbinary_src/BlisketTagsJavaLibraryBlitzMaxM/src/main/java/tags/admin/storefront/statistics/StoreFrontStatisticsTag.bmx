' Generated Code Do Not Modify
' package tags.admin.storefront.statistics
' juses StoreValidationTransformTag GLOBALS2 Exception AbResponseHandler LicensingException JspTagException

Type StoreFrontStatisticsTag Extends StoreValidationTransformTag
    

    Method jinit_StoreFrontStatisticsTag:StoreFrontStatisticsTag()
        Self.jinit_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Self.setName("Validation StoreFrontStatistics View")
                    Self.setObjectFile("views.admin.storefront.statistics.ValidationStoreFrontStatisticsView")
                Else
                    Throw New Exception.jinit_Exception("No Such View Command: " + JR.str(Self.getCommand()))
                End If
                Return Super.doStartTag()
            End If
            Throw New Exception.jinit_Exception("Command Null")
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type StoreFrontStatisticsTag_S
    Global jinst:StoreFrontStatisticsTag_S

    Function jc:StoreFrontStatisticsTag_S()
        If jinst = Null Then
            jinst = New StoreFrontStatisticsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

