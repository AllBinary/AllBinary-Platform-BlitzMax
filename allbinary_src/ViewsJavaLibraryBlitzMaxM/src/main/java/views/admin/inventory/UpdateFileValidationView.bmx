' Generated Code Do Not Modify
' package views.admin.inventory
' juses InventoryItemView ValidationComponentInterface LogUtil CommonStrings TransformInfoInterface Exception GLOBALS2 LogConfigTypes LogConfigTypeFactory JBoolean BasicItemValidation StoreFrontFactory StoreFrontInterface StringMaker URLGLOBALS AbFile InventoryEntityFactory InventoryEntity HttpFileUploadUtil FileItem Document Node CommonSeps MoneyException FileData StringValidationUtil

Type UpdateFileValidationView Extends InventoryItemView Implements ValidationComponentInterface
    ' logUtil is the field of InventoryItemView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpdateFileValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UpdateFileValidationView:UpdateFileValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_InventoryItemView(transformInfoInterface_l)
        Self.jfields_UpdateFileValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local command:String = String(Self.getRequestHashMap().get(GLOBALS2_S.jc().ADMINCOMMAND))
            If (command = Null) Or ((command).Compare(UpdateFileValidationView_S.jc().UPDATEPRODUCT) <> 0) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Invalid AdminCommand=" + command, Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            If New BasicItemValidation.jinit_BasicItemValidation(Self.itemInterface_t).isValid() = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("BasicItem is not valid", Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getWeblisketSession().getStoreName())
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getWebappPath())
            stringBuffer.append(storeFrontInterface_l.getCurrentHostNamePath())
            stringBuffer.append(Self.itemInterface_t.getCategory())
            Local fullCategory:String = stringBuffer.toString()
            Local categoryFile:AbFile = AbFile_S.createAbFile(fullCategory)
            If (Not categoryFile.isDirectory()) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Category Does Not Exist: " + fullCategory, Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local inventoryEntity_l:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
            If inventoryEntity_l.getItem(Self.itemInterface_t.getId()) = Null Then
                Return JBoolean_S.jc().FALSE_
            End If
            Local anyType:Object = Self.getRequestHashMap().get(Self.basicItemData_t.IMAGE)
            If HttpFileUploadUtil_S.getInstance().isValid(anyType) Then
                Local fileItem_l:FileItem = FileItem(anyType)
                Local size:Long = fileItem_l.getSize()
                Local fileName:String = fileItem_l.getName()
                HttpFileUploadUtil_S.log(fileItem_l)
                If Self.isValid(fileName, size) = JBoolean_S.jc().FALSE_ Then
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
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
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local command:String = String(Self.getRequestHashMap().get(GLOBALS2_S.jc().ADMINCOMMAND))
        If (command = Null) Or ((command).Compare(UpdateFileValidationView_S.jc().UPDATEPRODUCT) <> 0) Then
            Return CommonSeps_S.getInstance().SPACE
        End If
        stringBuffer.append(New BasicItemValidation.jinit_BasicItemValidation(Self.itemInterface_t).validationInfo())
        Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getWeblisketSession().getStoreName())
        Local fullCategory:String = (String(URLGLOBALS_S.getWebappPath()) + storeFrontInterface_l.getCurrentHostNamePath()) + Self.itemInterface_t.getCategory()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Category: " + fullCategory, Self, "validationInfo()")
        End If
        Try
            If InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().getItem(Self.itemInterface_t.getId()) = Null Then
                stringBuffer.append("Item does not exist.<br>")
            End If
        Catch e:MoneyException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Existing Item With MoneyException", Self, "validationInfo()")
            End If
        End Try
        Local anyType:Object = Self.getRequestHashMap().get(Self.basicItemData_t.IMAGE)
        If HttpFileUploadUtil_S.getInstance().isValid(anyType) Then
            Local fileItem_l:FileItem = FileItem(anyType)
            Local size:Long = fileItem_l.getSize()
            Local fileName:String = fileItem_l.getName()
            Local fileItemFieldName:String = fileItem_l.getFieldName()
            Self.validationInfo(stringBuffer, fileName, fileItemFieldName, size)
        End If
        Return stringBuffer.toString()
    End Method
    

    Method isValid:JBoolean(fileName:String, size:Long)
        Local fileData_l:FileData = FileData_S.getInstance()
        If size > Long(fileData_l.MINIMAGEFILESIZE) Then
            If size < Long(fileData_l.MAXIMAGEFILESIZE) Then
                If (Not StringValidationUtil_S.getInstance().isValidRequired(fileName, fileData_l.MINLEN, fileData_l.MAXLEN)) Then
                    Return JBoolean_S.jc().FALSE_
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
                        stringBuffer.append("and <")
                        stringBuffer.appendint(fileData_l.MAXLEN)
                        stringBuffer.append("<br />")
                    End If
                Else
                    stringBuffer.append("Image File Is Not The Right Size. ")
                    stringBuffer.appendint(fileData_l.MINIMAGEFILESIZE)
                    stringBuffer.append("< > ")
                    stringBuffer.appendint(fileData_l.MAXIMAGEFILESIZE)
                    stringBuffer.append("<br />")
                End If
            End If
        End If
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type UpdateFileValidationView_S
    Global jinst:UpdateFileValidationView_S
    Field UPDATEPRODUCT:String

    Function jc:UpdateFileValidationView_S()
        If jinst = Null Then
            jinst = New UpdateFileValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.UPDATEPRODUCT = CommonStrings_S.getInstance().UPDATE
    End Method
End Type

