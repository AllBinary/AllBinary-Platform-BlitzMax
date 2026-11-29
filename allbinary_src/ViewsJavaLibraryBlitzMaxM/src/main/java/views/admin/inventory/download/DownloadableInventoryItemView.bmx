' Generated Code Do Not Modify
' package views.admin.inventory.download
' juses HttpStoreComponentView RequestMapInterface LogUtil BasicItemData HttpServletRequest ItemInterface DownloadableItem HashMap TransformInfoInterface Exception MultipartRequestParams BasicArrayListD BasicArrayList DownloadableItemView BasicItemView LogConfigTypes LogConfigTypeFactory AbFile StringMaker FileUtil ByteArrayInputStream FileItem ZipFileUtil StoreFrontFactory StoreFrontInterface FilePathData URLGLOBALS

Type DownloadableInventoryItemView Extends HttpStoreComponentView Implements RequestMapInterface
    ' logUtil is the field of HttpStoreComponentView
    Field basicItemData_t:BasicItemData
    Field request:HttpServletRequest
    Field id:String
    Field itemInterface_t:ItemInterface
    Field downloadableItem_t:DownloadableItem
    Field requestHashMap_DownloadableInventoryItemView:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownloadableInventoryItemView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_DownloadableInventoryItemView:DownloadableInventoryItemView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_DownloadableInventoryItemView()
        Self.request = HttpServletRequest(Self.getPageContext().getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method jinit_DownloadableInventoryItemView:DownloadableInventoryItemView(transformInfoInterface_l:TransformInfoInterface, empty:String)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_DownloadableInventoryItemView()
        Self.request = HttpServletRequest(Self.getPageContext().getRequest())
        Return Self
    End Method
    

    Method getTypeId:Int()
        Return DownloadableInventoryItemView_S.jc().TYPE_ID
    End Method
    

    Method getFormData()
        Self.setRequestHashMap(New MultipartRequestParams.jinit_MultipartRequestParams(Self.request).toHashMap())
        Self.id = String(Self.getRequestHashMap().get(Self.basicItemData_t.ID))
    End Method
    

    Method addDomNodeInterfaces()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        If Self.downloadableItem_t <> Null Then
            vector.add(New DownloadableItemView.jinit_DownloadableItemView(Self.downloadableItem_t))
        End If
        Self.addDomNodeInterface(New BasicItemView.jinit_BasicItemView(Self.itemInterface_t, vector))
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
            Return Super.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method processFile(fileItem_l:FileItem)
        Local fileName:String = fileItem_l.getName()
        Local fullPath:String = Self.getItemFilePath()
        Local itemResourceFile:AbFile = AbFile_S.createAbFile(fullPath)
        itemResourceFile.mkdir()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(fullPath)
        stringBuffer.append(fileName)
        Self.logUtil_t.putF("FileName: " + fileName, Self, "processFile()")
        Local file:AbFile = AbFile_S.createAbFile(stringBuffer.toString())
        Self.logUtil_t.putF(file.getPath(), Self, "processFiles()")
        file.createNewFile()
        Local byteArray:Int[] = fileItem_l.get()
        FileUtil_S.getInstance().write(New ByteArrayInputStream.jinit_ByteArrayInputStream(byteArray), file)
    End Method
    

    Method unzip(fileItem_l:FileItem)
        Local fileName:String = fileItem_l.getName()
        Local fullPath:String = Self.getItemFilePath()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(fullPath)
        stringBuffer.append(fileName)
        Self.logUtil_t.putF("FileName: " + fileName, Self, "unzip()")
        Local file:AbFile = AbFile_S.createAbFile(stringBuffer.toString())
        Self.logUtil_t.putF(file.getPath(), Self, "unzip()")
        ZipFileUtil_S.getInstance().unzip(fullPath, file, fileName)
    End Method
    

    Method getItemFilePath:String()
        Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getWeblisketSession().getStoreName())
        Local filePathData_l:FilePathData = FilePathData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getWebappPath())
        stringBuffer.append(storeFrontInterface_l.getCurrentHostNamePath())
        stringBuffer.append(Self.itemInterface_t.getCategory())
        stringBuffer.appendchar(filePathData_l.SEPARATORCHAR)
        stringBuffer.append(Self.itemInterface_t.getId())
        stringBuffer.appendchar(filePathData_l.SEPARATORCHAR)
        stringBuffer.append(Self.downloadableItem_t.getId())
        stringBuffer.appendchar(filePathData_l.SEPARATORCHAR)
        Return stringBuffer.toString()
    End Method
    

    Method setRequestHashMap(requestHashMap:HashMap)
        Self.requestHashMap_DownloadableInventoryItemView = requestHashMap
    End Method
    

    Method getRequestHashMap:HashMap()
        Return Self.requestHashMap_DownloadableInventoryItemView
    End Method
    

    Method getDownloadableItem:DownloadableItem()
        Return Self.downloadableItem_t
    End Method
End Type

Type DownloadableInventoryItemView_S
    Global jinst:DownloadableInventoryItemView_S
    Field TYPE_ID:Int

    Function jc:DownloadableInventoryItemView_S()
        If jinst = Null Then
            jinst = New DownloadableInventoryItemView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TYPE_ID = 11
    End Method
End Type

