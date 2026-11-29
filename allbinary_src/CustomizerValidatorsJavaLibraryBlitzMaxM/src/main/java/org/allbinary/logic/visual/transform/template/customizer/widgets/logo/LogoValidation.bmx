' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
' juses Validation DomNodeInterface LogUtil FileItem AbPath DomSearchHelper LogoData StringUtil Node Exception HashMap HttpRequestUtil LogConfigTypes LogConfigTypeFactory StringMaker JBoolean FileData StringValidationUtil Document StdUtil ModDomHelper LogoImageFileUtil

Type LogoValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field logoFileItem_LogoValidation:FileItem
    Field logoAbPath_LogoValidation:AbPath
    Field logoFile_LogoValidation:String
    Field isFile_LogoValidation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogoValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LogoValidation:LogoValidation()
        Self.jinit_Validation()
        Self.jfields_LogoValidation()
        Self.isFile_LogoValidation = False
        Self.logoAbPath_LogoValidation = Null
        Self.logoFile_LogoValidation = Null
        Return Self
    End Method
    

    Method jinit_LogoValidation:LogoValidation(node_l:Node)
        Self.jinit_Validation()
        Self.jfields_LogoValidation()
        Self.isFile_LogoValidation = False
        Self.logoAbPath_LogoValidation = New AbPath.jinit_AbPath(DomSearchHelper_S.getNode(LogoData_S.getInstance().IMAGEPATH, node_l.getChildNodes()).getNodeValue(), StringUtil_S.getInstance().EMPTY_STRING)
        Self.logoFile_LogoValidation = DomSearchHelper_S.getNode(LogoData_S.getInstance().IMAGEFILENAME, node_l.getChildNodes()).getNodeValue()
        Return Self
    End Method
    

    Method jinit_LogoValidation:LogoValidation(hashMap_l:HashMap)
        Self.jinit_Validation()
        Self.jfields_LogoValidation()
        Self.isFile_LogoValidation = True
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method getFormData(hashMap_l:HashMap)
        Self.logoFileItem_LogoValidation = FileItem(hashMap_l.get(LogoData_S.getInstance().IMAGE))
        Self.logoAbPath_LogoValidation = New AbPath.jinit_AbPath(String(hashMap_l.get(LogoData_S.getInstance().IMAGEPATH)), StringUtil_S.getInstance().EMPTY_STRING)
        If Self.logoFileItem_LogoValidation <> Null Then
            Self.logoFile_LogoValidation = HttpRequestUtil_S.getInstance().generateFileName(Self.logoFileItem_LogoValidation.getName())
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("HashMap: ")
            stringBuffer.append(hashMap_l.toString())
            stringBuffer.append("~nLogoFileName: ")
            stringBuffer.append(Self.logoFile_LogoValidation)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "getFormData()")
        End If
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            Local fileData_l:FileData = FileData_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("LogoValidation", Self, Self.commonStrings_t.IS_VALID)
            End If
            If (Not StringValidationUtil_S.getInstance().isValidRequired(Self.logoAbPath_LogoValidation.toString(), 0, 512)) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("logoPath is invalid: " + Self.logoAbPath_LogoValidation.toString(), Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            If (Not StringValidationUtil_S.getInstance().isValidRequired(Self.logoFile_LogoValidation, fileData_l.MINLEN, fileData_l.MAXLEN)) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("logoFile is invalid: " + Self.logoFile_LogoValidation, Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            If Self.isFile_LogoValidation Then
                If Self.logoFileItem_LogoValidation = Null Then
                    Return JBoolean_S.jc().FALSE_
                End If
                If (Self.logoFileItem_LogoValidation.getSize() > fileData_l.MAXIMAGEFILESIZE) Or (Self.logoFileItem_LogoValidation.getSize() < fileData_l.MINIMAGEFILESIZE) Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                        Self.logUtil_t.putF((("Image File Is Not The Right Size. " + String(fileData_l.MINIMAGEFILESIZE)) + "< > ") + String(fileData_l.MAXIMAGEFILESIZE), Self, Self.commonStrings_t.IS_VALID)
                    End If
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Logo Validation: " + JR.str(valid), Self, Self.commonStrings_t.IS_VALID)
            End If
            Return valid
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
            stringBuffer.append("Logo is not valid.")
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
    

    Method toHashMap:HashMap()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(LogoData_S.getInstance().IMAGE, stringUtil_l.EMPTY_STRING)
        If Self.logoFile_LogoValidation <> Null Then
            hashMap_l.put(LogoData_S.getInstance().IMAGEPATH, Self.logoAbPath_LogoValidation.toString())
            hashMap_l.put(LogoData_S.getInstance().IMAGEFILENAME, Self.logoFile_LogoValidation)
        Else
            hashMap_l.put(LogoData_S.getInstance().IMAGEPATH, Null)
            hashMap_l.put(LogoData_S.getInstance().IMAGEFILENAME, Self.logoFile_LogoValidation)
        End If
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.toHashMap()
        Return ModDomHelper_S.createNameValueNodes(document_l, LogoData_S.getInstance().NAME, hashMap_l)
    End Method
    

    Method processLogoFile()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Processing logoFile: ")
            stringBuffer.append(Self.logoAbPath_LogoValidation.toString())
            stringBuffer.append(Self.logoFile_LogoValidation)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "processLogoFile()")
        End If
        New LogoImageFileUtil.jinit_LogoImageFileUtil(Self.logoAbPath_LogoValidation, Self.logoFile_LogoValidation).saveFiles(Self.logoFileItem_LogoValidation)
    End Method
End Type

Type LogoValidation_S
    Global jinst:LogoValidation_S

    Function jc:LogoValidation_S()
        If jinst = Null Then
            jinst = New LogoValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

