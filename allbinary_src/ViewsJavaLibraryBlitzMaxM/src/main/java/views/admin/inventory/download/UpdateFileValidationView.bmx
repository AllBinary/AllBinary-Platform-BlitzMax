' Generated Code Do Not Modify
' package views.admin.inventory.download
' juses DownloadableInventoryItemView ValidationComponentInterface LogUtil CommonStrings TransformInfoInterface Exception GLOBALS2 StringValidationUtil LogConfigTypes LogConfigTypeFactory JBoolean InventoryEntityFactory InventoryEntity MoneyException BasicItemValidation StoreFrontFactory StoreFrontInterface StringMaker URLGLOBALS AbFile DownloadItemData HttpFileUploadUtil FileItem JLong HashMap StringUtil DownloadableItem DownloadableItemValidation Document Node FileData

Type UpdateFileValidationView Extends DownloadableInventoryItemView Implements ValidationComponentInterface
    ' logUtil is the field of DownloadableInventoryItemView
    Field commonStrings_UpdateFileValidationView_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpdateFileValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_UpdateFileValidationView_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_UpdateFileValidationView:UpdateFileValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_DownloadableInventoryItemView(transformInfoInterface_l)
        Self.jfields_UpdateFileValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local command:String = String(Self.getRequestHashMap().get(GLOBALS2_S.jc().ADMINCOMMAND))
            If StringValidationUtil_S.getInstance().isEmpty(command) Or ((command).Compare(Self.commonStrings_UpdateFileValidationView_t.UPDATE) <> 0) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Invalid AdminCommand=" + command, Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Try
                Local inventoryEntity_l:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
                Self.itemInterface_t = inventoryEntity_l.getItem(Self.id)
            Catch e:MoneyException
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.put("Existing Item With MoneyException", Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID, e)
                End If
            End Try
            If Self.itemInterface_t = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Item Does Not Exist", Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            If New BasicItemValidation.jinit_BasicItemValidation(Self.itemInterface_t).isValid() = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("BasicItem is not valid", Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getWeblisketSession().getStoreName())
            Local fullCategory:String = New StringMaker.jinit_StringMaker().append(URLGLOBALS_S.getWebappPath()).append(storeFrontInterface_l.getCurrentHostNamePath()).append(Self.itemInterface_t.getCategory()).toString()
            Local categoryFile:AbFile = AbFile_S.createAbFile(fullCategory)
            If (Not categoryFile.isDirectory()) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Category Does Not Exist: " + fullCategory, Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local downloadableFileObject:Object = Self.getRequestHashMap().get(DownloadItemData_S.jc().FILE)
            If HttpFileUploadUtil_S.getInstance().isValid(downloadableFileObject) Then
                Local fileItem_l:FileItem = FileItem(downloadableFileObject)
                Local fileName:String = fileItem_l.getName()
                Local size:Long = fileItem_l.getSize()
                HttpFileUploadUtil_S.log(fileItem_l)
                If Self.isValid(fileName, size) = JBoolean_S.jc().FALSE_ Then
                    Return JBoolean_S.jc().FALSE_
                Else
                    Self.processFile(fileItem_l)
                    Self.getRequestHashMap().put(DownloadItemData_S.jc().SIZE, JLong_S.toString(size))
                End If
            Else
                Self.getRequestHashMap().remove(DownloadItemData_S.jc().FILE)
            End If
            Local licenseFileObject:Object = Self.getRequestHashMap().get(DownloadItemData_S.jc().LICENSE_FILE)
            If HttpFileUploadUtil_S.getInstance().isValid(licenseFileObject) Then
                Local fileItem_l:FileItem = FileItem(licenseFileObject)
                Local fileName:String = fileItem_l.getName()
                Local size:Long = fileItem_l.getSize()
                HttpFileUploadUtil_S.log(fileItem_l)
                If Self.isValid(fileName, size) = JBoolean_S.jc().FALSE_ Then
                Else
                    Self.processFile(fileItem_l)
                End If
            Else
                Self.getRequestHashMap().remove(DownloadItemData_S.jc().LICENSE_FILE)
            End If
            Local extraFilesObject:Object = Self.getRequestHashMap().get(DownloadItemData_S.jc().EXTRA_FILES)
            If HttpFileUploadUtil_S.getInstance().isValid(extraFilesObject) Then
                Local fileItem_l:FileItem = FileItem(extraFilesObject)
                Local fileName:String = fileItem_l.getName()
                Local size:Long = fileItem_l.getSize()
                HttpFileUploadUtil_S.log(fileItem_l)
                If Self.isValid(fileName, size) = JBoolean_S.jc().FALSE_ Then
                Else
                    Self.processFile(fileItem_l)
                    Self.unzip(fileItem_l)
                End If
            Else
                Self.getRequestHashMap().remove(DownloadItemData_S.jc().EXTRA_FILES)
            End If
            Local hashMap_l:HashMap = Self.getRequestHashMap()
            hashMap_l.put(Self.basicItemData_t.ID, Self.itemInterface_t.getId())
            Local licenseObject:Object = hashMap_l.get(DownloadItemData_S.jc().LICENSE_FILE)
            If licenseObject <> Null Then
                hashMap_l.put(DownloadItemData_S.jc().LICENSE_FILE, (FileItem(licenseObject)).getName())
            Else
                hashMap_l.put(DownloadItemData_S.jc().LICENSE_FILE, StringUtil_S.getInstance().EMPTY_STRING)
            End If
            Local fileObject:Object = hashMap_l.get(DownloadItemData_S.jc().FILE)
            If fileObject <> Null Then
                hashMap_l.put(DownloadItemData_S.jc().FILE, (FileItem(fileObject)).getName())
            Else
                hashMap_l.put(DownloadItemData_S.jc().FILE, StringUtil_S.getInstance().EMPTY_STRING)
            End If
            Self.downloadableItem_t = New DownloadableItem.jinit_DownloadableItem(hashMap_l)
            Local downloadableItemValidation_l:DownloadableItemValidation = New DownloadableItemValidation.jinit_DownloadableItemValidation(Self.downloadableItem_t)
            If downloadableItemValidation_l.isValid() = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("DownloadableItem is not valid", Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Exception in validation", Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID, e)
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
            If StringValidationUtil_S.getInstance().isEmpty(command) Or ((command).Compare(Self.commonStrings_UpdateFileValidationView_t.UPDATE) <> 0) Then
                Return StringUtil_S.getInstance().EMPTY_STRING
            End If
            If Self.itemInterface_t = Null Then
                Local ITEM_NOT_FOUND:String = "Item Does Not Exist"
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF(ITEM_NOT_FOUND, Self, "validationInfo()")
                End If
                Return ITEM_NOT_FOUND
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
                stringBuffer.append(" does not exist.")
                stringBuffer.append("<br />")
            End If
            Local downloadableFileObject:Object = Self.getRequestHashMap().get(DownloadItemData_S.jc().FILE)
            If HttpFileUploadUtil_S.getInstance().isValid(downloadableFileObject) Then
                Local fileItem_l:FileItem = FileItem(downloadableFileObject)
                Local fileName:String = fileItem_l.getName()
                Local size:Long = fileItem_l.getSize()
                Self.validationInfo(stringBuffer, fileName, size)
            Else
                stringBuffer.append("Download File Missing")
                stringBuffer.append("<br/>")
            End If
            Local licenseFileObject:Object = Self.getRequestHashMap().get(DownloadItemData_S.jc().LICENSE_FILE)
            If HttpFileUploadUtil_S.getInstance().isValid(licenseFileObject) Then
                Local fileItem_l:FileItem = FileItem(licenseFileObject)
                Local fileName:String = fileItem_l.getName()
                Local size:Long = fileItem_l.getSize()
                Self.validationInfo(stringBuffer, fileName, size)
            Else
            End If
            Local extraFilesObject:Object = Self.getRequestHashMap().get(DownloadItemData_S.jc().EXTRA_FILES)
            If HttpFileUploadUtil_S.getInstance().isValid(extraFilesObject) Then
                Local fileItem_l:FileItem = FileItem(extraFilesObject)
                Local fileName:String = fileItem_l.getName()
                Local size:Long = fileItem_l.getSize()
                Self.validationInfo(stringBuffer, fileName, size)
            Else
            End If
            If Self.downloadableItem_t <> Null Then
                Local downloadableItemValidation_l:DownloadableItemValidation = New DownloadableItemValidation.jinit_DownloadableItemValidation(Self.downloadableItem_t)
                If downloadableItemValidation_l.isValid() = JBoolean_S.jc().FALSE_ Then
                    Local log:String = downloadableItemValidation_l.validationInfo()
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                        Self.logUtil_t.putF(log, Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
                    End If
                    stringBuffer.append(log)
                    stringBuffer.append("<br/>")
                End If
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
        If size > Long(fileData_l.MINDOWNLOADABLEFILESIZE) Then
            If size < Long(fileData_l.MAXDOWNLOADABLEFILESIZE) Then
                If (Not StringValidationUtil_S.getInstance().isValidRequired(fileName, fileData_l.MINLEN, fileData_l.MAXLEN)) Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                        stringBuffer.append("File name is not valid: ")
                        stringBuffer.append(fileName)
                        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
                    End If
                    Return JBoolean_S.jc().FALSE_
                Else
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("File Size To Large: ")
                    stringBuffer.appendlong(size)
                    stringBuffer.append(">")
                    stringBuffer.appendint(fileData_l.MAXDOWNLOADABLEFILESIZE)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("File Size To Small: ")
                stringBuffer.appendlong(size)
                stringBuffer.append(">")
                stringBuffer.appendint(fileData_l.MINDOWNLOADABLEFILESIZE)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_UpdateFileValidationView_t.IS_VALID)
            End If
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo(stringBuffer:StringMaker, fileName:String, size:Long)
        Local fileData_l:FileData = FileData_S.getInstance()
        If size > Long(fileData_l.MINDOWNLOADABLEFILESIZE) Then
            If size < Long(fileData_l.MAXDOWNLOADABLEFILESIZE) Then
                If (Not StringValidationUtil_S.getInstance().isValidRequired(fileName, fileData_l.MINLEN, fileData_l.MAXLEN)) Then
                    stringBuffer.append("File Name must be more than ")
                    stringBuffer.appendint(fileData_l.MINLEN)
                    stringBuffer.append(" and less than ")
                    stringBuffer.appendint(fileData_l.MAXLEN)
                    stringBuffer.append(" characters in length: ")
                    stringBuffer.append(fileName)
                    stringBuffer.append("<br/>")
                Else
                End If
            Else
                stringBuffer.append("File Is Not The Right Size. ")
                stringBuffer.appendint(fileData_l.MINDOWNLOADABLEFILESIZE)
                stringBuffer.append("< >")
                stringBuffer.appendint(fileData_l.MAXDOWNLOADABLEFILESIZE)
                stringBuffer.append("<br/>")
            End If
        End If
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type UpdateFileValidationView_S
    Global jinst:UpdateFileValidationView_S

    Function jc:UpdateFileValidationView_S()
        If jinst = Null Then
            jinst = New UpdateFileValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

