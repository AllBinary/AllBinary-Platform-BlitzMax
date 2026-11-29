' Generated Code Do Not Modify
' package taghelpers
' juses ViewHelper ValidationComponentInterface LogUtil LogConfigTypes LogConfigTypeFactory HashMap PageContext Exception JBoolean Document Node

Type ValidationViewHelper Extends ViewHelper Implements ValidationComponentInterface
    ' logUtil is the field of ViewHelper
    Field viewInterface_ValidationViewHelper:ValidationComponentInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ValidationViewHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ValidationViewHelper:ValidationViewHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ViewHelper(hashMap_l, pageContext_l)
        Self.jfields_ValidationViewHelper()
        Self.viewInterface_ValidationViewHelper = ValidationComponentInterface(Self.getViewObject())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF("Started", Self, Self.commonStrings_t.IS_VALID)
            End If
            Return Self.viewInterface_ValidationViewHelper.isValid()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Return Self.viewInterface_ValidationViewHelper.validationInfo()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "validationInfo()", e)
            End If
            Return "Unknown Validation Error"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Try
            Return Self.viewInterface_ValidationViewHelper.toValidationInfoDoc()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toValidationInfoDoc()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Try
            Return Self.viewInterface_ValidationViewHelper.toValidationInfoNode(document_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toValidationInfoNode()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type ValidationViewHelper_S
    Global jinst:ValidationViewHelper_S

    Function jc:ValidationViewHelper_S()
        If jinst = Null Then
            jinst = New ValidationViewHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

