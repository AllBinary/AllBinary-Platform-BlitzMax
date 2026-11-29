' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses Validation LogUtil ItemInterface AbSqlData JBoolean StringValidationUtil LogConfigTypes LogConfigTypeFactory Exception StringMaker Document Node

Type BasicItemValidation Extends Validation
    Field logUtil_t:LogUtil
    Field MAXWEIGHT_BasicItemValidation:Int
    Field MAXPRICE_BasicItemValidation:Int
    Field itemInterface_BasicItemValidation_t:ItemInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicItemValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.MAXWEIGHT_BasicItemValidation = 14
        Self.MAXPRICE_BasicItemValidation = 14
    End Method
    

    Method jinit_BasicItemValidation:BasicItemValidation(itemInterface_l:ItemInterface)
        Self.jinit_Validation()
        Self.jfields_BasicItemValidation()
        Self.itemInterface_BasicItemValidation_t = itemInterface_l
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If ((Self.itemInterface_BasicItemValidation_t.getId() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getId()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getId()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If (Self.itemInterface_BasicItemValidation_t.getId() <> Null) And (Not stringValidationUtil_l.isNumber(Self.itemInterface_BasicItemValidation_t.getId())) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getNumber() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getNumber()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getNumber()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If (Self.itemInterface_BasicItemValidation_t.getNumber() <> Null) And (Not stringValidationUtil_l.isNumber(Self.itemInterface_BasicItemValidation_t.getNumber())) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getInBaskets() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getInBaskets()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getInBaskets()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If (Self.itemInterface_BasicItemValidation_t.getInBaskets() <> Null) And (Not stringValidationUtil_l.isNumber(Self.itemInterface_BasicItemValidation_t.getInBaskets())) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getWeight() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getWeight()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getWeight()).Length > Self.MAXWEIGHT_BasicItemValidation) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If (Self.itemInterface_BasicItemValidation_t.getWeight() <> Null) And (Not stringValidationUtil_l.isNumber(Self.itemInterface_BasicItemValidation_t.getWeight())) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getEnabled() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getEnabled()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getEnabled()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getNewOrUsed() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getNewOrUsed()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getNewOrUsed()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getSummary() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getSummary()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getSummary()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getDescription() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getDescription()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getDescription()).Length > AbSqlData_S.jc().MAXBLOB) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getKeywords() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getKeywords()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getKeywords()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getCategory() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getCategory()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getCategory()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getType() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getType()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getType()).Length > AbSqlData_S.jc().MAXSTRING) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If (Self.itemInterface_BasicItemValidation_t.getPrice() = Null) Or (Not Self.itemInterface_BasicItemValidation_t.getPrice().isValid()) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getCustoms() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getCustoms()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getCustoms()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getDownloads() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getDownloads()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getDownloads()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getGroups() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getGroups()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getGroups()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getOptions() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getOptions()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getOptions()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getPermissions() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getPermissions()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getPermissions()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getSpecials() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getSpecials()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getSpecials()).Length > AbSqlData_S.jc().MAXNUM) Then
                Return JBoolean_S.jc().FALSE_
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
            If ((Self.itemInterface_BasicItemValidation_t.getId() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getId()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getId()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Id is invalid. Must be number < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
            End If
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If (Self.itemInterface_BasicItemValidation_t.getId() <> Null) And (Not stringValidationUtil_l.isNumber(Self.itemInterface_BasicItemValidation_t.getId())) Then
                stringBuffer.append("Id is invalid. Must be > 0.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getNumber() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getNumber()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getNumber()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Number of items is invalid. Must be number < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
            End If
            If (Self.itemInterface_BasicItemValidation_t.getNumber() <> Null) And (Not stringValidationUtil_l.isNumber(Self.itemInterface_BasicItemValidation_t.getNumber())) Then
                stringBuffer.append("Number of items value is not a valid number.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getInBaskets() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getInBaskets()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getInBaskets()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Number in baskets is invalid. Must be < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
            End If
            If (Self.itemInterface_BasicItemValidation_t.getInBaskets() <> Null) And (Not stringValidationUtil_l.isNumber(Self.itemInterface_BasicItemValidation_t.getInBaskets())) Then
                stringBuffer.append("In Baskets value is not a valid number.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getWeight() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getWeight()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getWeight()).Length > Self.MAXWEIGHT_BasicItemValidation) Then
                stringBuffer.append(("Weight value is invalid. Must be < " + String(Self.MAXWEIGHT_BasicItemValidation)) + " and > 0 digits.<br />")
            End If
            If (Self.itemInterface_BasicItemValidation_t.getWeight() <> Null) And (Not stringValidationUtil_l.isNumber(Self.itemInterface_BasicItemValidation_t.getWeight())) Then
                stringBuffer.append("Weight value is not a valid number.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getEnabled() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getEnabled()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getEnabled()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append(("For Sale value is invalid. Must be < " + String(AbSqlData_S.jc().MAXSTRING)) + " and > 0 characters long.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getNewOrUsed() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getNewOrUsed()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getNewOrUsed()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append(("New Or Used value is invalid. Must be < " + String(AbSqlData_S.jc().MAXSTRING)) + " and > 0 characters long.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getSummary() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getSummary()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getSummary()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append(("Summary value is invalid. Must be < " + String(AbSqlData_S.jc().MAXSTRING)) + " and > 0 characters long.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getDescription() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getDescription()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getDescription()).Length > AbSqlData_S.jc().MAXBLOB) Then
                stringBuffer.append(("Description value is invalid. Must be < " + String(AbSqlData_S.jc().MAXBLOB)) + " and > 0 characters long.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getKeywords() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getKeywords()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getKeywords()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append(("Keywords value is invalid. Must be < " + String(AbSqlData_S.jc().MAXSTRING)) + " and > 0 characters long.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getCategory() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getCategory()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getCategory()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append(("Category value is invalid. Must be < " + String(AbSqlData_S.jc().MAXSTRING)) + " and > 0 characters long.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getType() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getType()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getType()).Length > AbSqlData_S.jc().MAXSTRING) Then
                stringBuffer.append(("Type value is invalid. Must be < " + String(AbSqlData_S.jc().MAXSTRING)) + " and > 0 characters long.<br />")
            End If
            If (Self.itemInterface_BasicItemValidation_t.getPrice() = Null) Or (Not Self.itemInterface_BasicItemValidation_t.getPrice().isValid()) Then
                stringBuffer.append(("Price value is invalid. Must be < " + String(Self.MAXPRICE_BasicItemValidation)) + " and > 0 in length.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getCustoms() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getCustoms()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getCustoms()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Custom items value is invalid. Must be number < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getDownloads() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getDownloads()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getDownloads()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Downloadable item value is invalid. Must be number < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getGroups() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getGroups()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getGroups()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Group item value is invalid. Must be number < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getOptions() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getOptions()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getOptions()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Option item value is invalid. Must be number < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getPermissions() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getPermissions()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getPermissions()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Permission item value is invalid. Must be number < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
            End If
            If ((Self.itemInterface_BasicItemValidation_t.getSpecials() = Null) Or ((Self.itemInterface_BasicItemValidation_t.getSpecials()).Length < 1)) Or ((Self.itemInterface_BasicItemValidation_t.getSpecials()).Length > AbSqlData_S.jc().MAXNUM) Then
                stringBuffer.append(("Special item value is invalid. Must be number < " + String(AbSqlData_S.jc().MAXNUM)) + " and > 0 digits.<br />")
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

Type BasicItemValidation_S
    Global jinst:BasicItemValidation_S

    Function jc:BasicItemValidation_S()
        If jinst = Null Then
            jinst = New BasicItemValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

