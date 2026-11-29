' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.download
' juses Validation LogUtil DownloadableItem AbSqlData JBoolean StringValidationUtil LogConfigTypes LogConfigTypeFactory Exception StringMaker Document Node

Type DownloadableItemValidation Extends Validation
    Field logUtil_t:LogUtil
    Field downloadableItem_DownloadableItemValidation_t:DownloadableItem

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownloadableItemValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DownloadableItemValidation:DownloadableItemValidation(downloadableItem_l:DownloadableItem)
        Self.jinit_Validation()
        Self.jfields_DownloadableItemValidation()
        Self.downloadableItem_DownloadableItemValidation_t = downloadableItem_l
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If ((Self.downloadableItem_DownloadableItemValidation_t.getId() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getId()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getId()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If (Self.downloadableItem_DownloadableItemValidation_t.getId() <> Null) And (Not StringValidationUtil_S.getInstance().isNumber(Self.downloadableItem_DownloadableItemValidation_t.getId())) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getSystem() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getSystem()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getSystem()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getPlatform() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getPlatform()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getPlatform()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getSpecialName() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getSpecialName()).Length < 0)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getSpecialName()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getVersion() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getVersion()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getVersion()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getChanges() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getChanges()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getChanges()).Length > AbSqlData_S.jc().MAXBLOB) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If Self.downloadableItem_DownloadableItemValidation_t.getSize() = Null Then
                Return JBoolean_S.jc().FALSE_
            Else
                Local size:String = Self.downloadableItem_DownloadableItemValidation_t.getSize().toString()
                If ((size).Length < 1) Or ((size).Length > AbSqlData_S.jc().MAXNUM) Then
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
            If Self.downloadableItem_DownloadableItemValidation_t.getValidTime() = Null Then
                Return JBoolean_S.jc().FALSE_
            Else
                Local size:String = Self.downloadableItem_DownloadableItemValidation_t.getValidTime().toString()
                If ((size).Length < 1) Or ((size).Length > AbSqlData_S.jc().MAXNUM) Then
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
            If Self.downloadableItem_DownloadableItemValidation_t.getRetries() = Null Then
                Return JBoolean_S.jc().FALSE_
            Else
                Local size:String = Self.downloadableItem_DownloadableItemValidation_t.getRetries()
                If ((size).Length < 1) Or ((size).Length > AbSqlData_S.jc().MAXNUM) Then
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If ((Self.downloadableItem_DownloadableItemValidation_t.getId() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getId()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getId()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append("Id is invalid. Must be number < ")
                stringBuffer.appendint(AbSqlData_S.jc().MAXNUM)
                stringBuffer.append(" and > 0 digits.<br/>")
            End If
            If (Self.downloadableItem_DownloadableItemValidation_t.getId() <> Null) And (Not StringValidationUtil_S.getInstance().isNumber(Self.downloadableItem_DownloadableItemValidation_t.getId())) Then
                stringBuffer.append("Id is invalid. Must be > 0.<br/>")
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getSystem() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getSystem()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getSystem()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append("System value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData_S.jc().MAXSTRING)
                stringBuffer.append(" and > 0 characters long.<br/>")
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getPlatform() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getPlatform()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getPlatform()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append("Platform value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData_S.jc().MAXSTRING)
                stringBuffer.append(" and > 0 characters long.<br/>")
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getSpecialName() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getSpecialName()).Length < 0)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getSpecialName()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append("Special Name value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData_S.jc().MAXSTRING)
                stringBuffer.append(" and > 0 characters long.<br/>")
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getVersion() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getVersion()).Length < 1)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getVersion()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append("Version value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData_S.jc().MAXSTRING)
                stringBuffer.append(" and > 0 characters long.<br/>")
            End If
            If ((Self.downloadableItem_DownloadableItemValidation_t.getChanges() = Null) Or ((Self.downloadableItem_DownloadableItemValidation_t.getChanges()).Length < 0)) Or ((Self.downloadableItem_DownloadableItemValidation_t.getChanges()).Length > AbSqlData_S.jc().MAXBLOB) Then
                stringBuffer.append("Changes value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData_S.jc().MAXBLOB)
                stringBuffer.append(" and >= 0 characters long.<br/>")
            End If
            If Self.downloadableItem_DownloadableItemValidation_t.getSize() = Null Then
                stringBuffer.append("File Size is null")
            Else
                Local size:String = Self.downloadableItem_DownloadableItemValidation_t.getSize().toString()
                If ((size).Length < 1) Or ((size).Length > AbSqlData_S.jc().MAXNUM) Then
                    stringBuffer.append("File Size is invalid. Must be number < ")
                    stringBuffer.appendint(AbSqlData_S.jc().MAXNUM)
                    stringBuffer.append(" and > 0 digits.<br/>")
                End If
            End If
            If Self.downloadableItem_DownloadableItemValidation_t.getValidTime() = Null Then
                stringBuffer.append("Valid Time is null")
            Else
                Local size:String = Self.downloadableItem_DownloadableItemValidation_t.getValidTime().toString()
                If ((size).Length < 1) Or ((size).Length > AbSqlData_S.jc().MAXNUM) Then
                    stringBuffer.append("Valid Time is invalid. Must be number < ")
                    stringBuffer.appendint(AbSqlData_S.jc().MAXNUM)
                    stringBuffer.append(" and > 0 digits.<br/>")
                End If
            End If
            If Self.downloadableItem_DownloadableItemValidation_t.getRetries() = Null Then
                stringBuffer.append("Retries is null")
            Else
                Local size:String = Self.downloadableItem_DownloadableItemValidation_t.getRetries()
                If ((size).Length < 1) Or ((size).Length > AbSqlData_S.jc().MAXNUM) Then
                    stringBuffer.append("Retries is invalid. Must be number < ")
                    stringBuffer.appendint(AbSqlData_S.jc().MAXNUM)
                    stringBuffer.append(" and > 0 digits.<br/>")
                End If
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
End Type

Type DownloadableItemValidation_S
    Global jinst:DownloadableItemValidation_S

    Function jc:DownloadableItemValidation_S()
        If jinst = Null Then
            jinst = New DownloadableItemValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

