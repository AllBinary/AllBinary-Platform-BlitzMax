' Generated Code Do Not Modify
' package views.admin.inventory
' juses InventoryItemView ValidationComponentInterface LogUtil BasicItemData CommonLabels TransformInfoInterface Exception GLOBALS2 StringValidationUtil LogConfigTypes LogConfigTypeFactory StringMaker JBoolean BasicItemValidation StoreFrontFactory StoreFrontInterface URLGLOBALS AbFile InventoryEntityFactory HttpFileUploadUtil FileItem Document Node StringUtil MoneyException FileData AbPathData UploadMediaSingleton

Type AddFileValidationView Extends InventoryItemView Implements ValidationComponentInterface
    ' logUtil is the field of InventoryItemView
    ' basicItemData is the field of InventoryItemView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AddFileValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_AddFileValidationView:AddFileValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_InventoryItemView(transformInfoInterface_l)
        Self.jfields_AddFileValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local command:String = String(Self.getRequestHashMap().get(GLOBALS2_S.jc().ADMINCOMMAND))
            If StringValidationUtil_S.getInstance().isEmpty(command) Or (((command).Compare(AddFileValidationView_S.jc().ADDPRODUCT) <> 0) And ((command).Compare(AddFileValidationView_S.jc().NEXTSTEP) <> 0)) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("Invalid AdminCommand: ")
                    stringBuffer.append(command)
                    stringBuffer.append(" must be: ")
                    stringBuffer.append(AddFileValidationView_S.jc().ADDPRODUCT)
                    stringBuffer.append(" or ")
                    stringBuffer.append(AddFileValidationView_S.jc().NEXTSTEP)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local basicItemValidation_l:BasicItemValidation = New BasicItemValidation.jinit_BasicItemValidation(Self.itemInterface_t)
            If basicItemValidation_l.isValid() = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF(basicItemValidation_l.validationInfo(), Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getWeblisketSession().getStoreName())
            Self.itemInterface_t.setCategory(storeFrontInterface_l.getCategoryPath() + Self.itemInterface_t.getCategory())
            Local fullCategory:String = New StringMaker.jinit_StringMaker().append(URLGLOBALS_S.getWebappPath()).append(storeFrontInterface_l.getCurrentHostNamePath()).append(Self.itemInterface_t.getCategory()).toString()
            Local categoryFile:AbFile = AbFile_S.createAbFile(fullCategory)
            If (Not categoryFile.isDirectory()) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Category Does Not Exist: " + fullCategory, Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            If InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().getItem(Self.itemInterface_t.getId()) <> Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Item Already Exists", Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local imageFileItemObject:Object = Self.getRequestHashMap().get(Self.basicItemData_t.IMAGE)
            If HttpFileUploadUtil_S.getInstance().isValid(imageFileItemObject) Then
                Local fileItem_l:FileItem = FileItem(imageFileItemObject)
                Local fileName:String = fileItem_l.getName()
                Local size:Long = fileItem_l.getSize()
                HttpFileUploadUtil_S.log(fileItem_l)
                If Self.isValid(fileName, size) = JBoolean_S.jc().FALSE_ Then
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Exception in validation", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local command:String = String(Self.getRequestHashMap().get(GLOBALS2_S.jc().ADMINCOMMAND))
            If StringValidationUtil_S.getInstance().isEmpty(command) Or (((command).Compare(AddFileValidationView_S.jc().ADDPRODUCT) <> 0) And ((command).Compare(AddFileValidationView_S.jc().NEXTSTEP) <> 0)) Then
                Return StringUtil_S.getInstance().EMPTY_STRING
            End If
            Local basicItemValidation_l:BasicItemValidation = New BasicItemValidation.jinit_BasicItemValidation(Self.itemInterface_t)
            If basicItemValidation_l.isValid() = JBoolean_S.jc().FALSE_ Then
                stringBuffer.append(basicItemValidation_l.validationInfo())
                stringBuffer.append("<br/>")
            End If
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getWeblisketSession().getStoreName())
            Local fullCategory:String = New StringMaker.jinit_StringMaker().append(URLGLOBALS_S.getWebappPath()).append(storeFrontInterface_l.getCurrentHostNamePath()).append(Self.itemInterface_t.getCategory()).toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Category: " + fullCategory, Self, "validationInfo()")
            End If
            Local categoryFile:AbFile = AbFile_S.createAbFile(fullCategory)
            If (Not categoryFile.isDirectory()) Then
                stringBuffer.append("Category ")
                stringBuffer.append(Self.itemInterface_t.getCategory())
                stringBuffer.append(" does not exist.<br />")
            End If
            Try
                If InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().getItem(Self.itemInterface_t.getId()) <> Null Then
                    stringBuffer.append("Id is already in use. Refresh the page for a valid id.<br/>")
                End If
            Catch e:MoneyException
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Existing Item With MoneyException", Self, "validationInfo()")
                End If
            End Try
            Local anyType:Object = Self.getRequestHashMap().get(Self.basicItemData_t.IMAGE)
            If HttpFileUploadUtil_S.getInstance().isValid(anyType) Then
                Local fileItem_l:FileItem = FileItem(anyType)
                Local fileName:String = fileItem_l.getName()
                Local fileItemFieldName:String = fileItem_l.getFieldName()
                Local size:Long = fileItem_l.getSize()
                Self.validationInfo(stringBuffer, fileName, fileItemFieldName, size)
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Getting Validation Info"
        End Try
        Return ""
    End Method
    

    Method isValid:JBoolean(fileName:String, size:Long)
        Local fileData_l:FileData = FileData_S.getInstance()
        If size > Long(fileData_l.MINIMAGEFILESIZE) Then
            If size < Long(fileData_l.MAXIMAGEFILESIZE) Then
                If (Not StringValidationUtil_S.getInstance().isValidRequired(fileName, fileData_l.MINLEN, fileData_l.MAXLEN)) Then
                    Return JBoolean_S.jc().FALSE_
                Else
                    Local pathData:AbPathData = AbPathData_S.getInstance()
                    Local extension:String = pathData.getExtension(fileName)
                    Local uploadMedia:UploadMediaSingleton = UploadMediaSingleton_S.getInstance()
                    If (Not uploadMedia.isWriterSupported(extension)) And (Not uploadMedia.isReaderSupported(extension)) Then
                        Return JBoolean_S.jc().FALSE_
                    End If
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("File Size To Large: ")
                    stringBuffer.appendlong(size)
                    stringBuffer.append(">")
                    stringBuffer.appendint(fileData_l.MAXIMAGEFILESIZE)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Self.processImageFiles()
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("File Size To Small: ")
                stringBuffer.appendlong(size)
                stringBuffer.append(">")
                stringBuffer.appendint(fileData_l.MINIMAGEFILESIZE)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
            End If
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo(stringBuffer:StringMaker, fileName:String, fileItemFieldName:String, size:Long)
        Local fileData_l:FileData = FileData_S.getInstance()
        If size > Long(fileData_l.MINIMAGEFILESIZE) Then
            If (fileItemFieldName).Compare(Self.basicItemData_t.IMAGE) = 0 Then
                If size < Long(fileData_l.MAXIMAGEFILESIZE) Then
                    If (Not StringValidationUtil_S.getInstance().isValidRequired(fileName, fileData_l.MINLEN, fileData_l.MAXLEN)) Then
                        stringBuffer.append("FileName must be >")
                        stringBuffer.appendint(fileData_l.MINLEN)
                        stringBuffer.append(" and <")
                        stringBuffer.appendint(fileData_l.MAXLEN)
                        stringBuffer.append("<br/>")
                    Else
                        Local pathData:AbPathData = AbPathData_S.getInstance()
                        Local extension:String = pathData.getExtension(fileName)
                        Local uploadMedia:UploadMediaSingleton = UploadMediaSingleton_S.getInstance()
                        If (Not uploadMedia.isWriterSupported(extension)) And (Not uploadMedia.isReaderSupported(extension)) Then
                            stringBuffer.append("Image type: ")
                            stringBuffer.append(extension)
                            stringBuffer.append(" not supported.<br />")
                        End If
                    End If
                Else
                    stringBuffer.append("Image File Is To Large. ")
                    stringBuffer.appendint(fileData_l.MINIMAGEFILESIZE)
                    stringBuffer.append(" < > ")
                    stringBuffer.appendint(fileData_l.MAXIMAGEFILESIZE)
                    stringBuffer.append("<br/>")
                End If
            End If
        Else
            stringBuffer.append("Image File Is To Small. ")
            stringBuffer.appendint(fileData_l.MINIMAGEFILESIZE)
            stringBuffer.append(" < > ")
            stringBuffer.appendint(fileData_l.MAXIMAGEFILESIZE)
            stringBuffer.append("<br/>")
        End If
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type AddFileValidationView_S
    Global jinst:AddFileValidationView_S
    Field ADDPRODUCT:String
    Field NEXTSTEP:String

    Function jc:AddFileValidationView_S()
        If jinst = Null Then
            jinst = New AddFileValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ADDPRODUCT = "Add Product"
        Self.NEXTSTEP = CommonLabels_S.getInstance().NEXT_ + " Step"
    End Method
End Type

