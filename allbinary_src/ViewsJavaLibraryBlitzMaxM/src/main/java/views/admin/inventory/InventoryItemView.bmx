' Generated Code Do Not Modify
' package views.admin.inventory
' juses HttpStoreComponentView RequestMapInterface LogUtil BasicItemData HttpServletRequest MediaData ItemInterface BasicArrayList HashMap TransformInfoInterface Exception MultipartRequestParams HttpFileUploadUtil FileItem HttpRequestUtil AbPathData PathUtil LogConfigTypes LogConfigTypeFactory StringMaker BasicItem BasicArrayListD DownloadableItem DownloadableItemView BasicItemView Set StoreFrontFactory StoreFrontInterface InventoryUploadMediaUtil

Type InventoryItemView Extends HttpStoreComponentView Implements RequestMapInterface
    ' logUtil is the field of HttpStoreComponentView
    Field basicItemData_t:BasicItemData
    Field request:HttpServletRequest
    Field imageFileName_InventoryItemView:String
    Field mediaData_InventoryItemView_t:MediaData
    Field itemInterface_t:ItemInterface
    Field downloadableItemVector:BasicArrayList
    Field requestHashMap_InventoryItemView:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryItemView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_InventoryItemView:InventoryItemView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_InventoryItemView()
        Self.request = HttpServletRequest(Self.getPageContext().getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method jinit_InventoryItemView:InventoryItemView(transformInfoInterface_l:TransformInfoInterface, empty:String)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_InventoryItemView()
        Self.request = HttpServletRequest(Self.getPageContext().getRequest())
        Return Self
    End Method
    

    Method getTypeId:Int()
        Return InventoryItemView_S.jc().TYPE_ID
    End Method
    

    Method getFormData()
        Self.setRequestHashMap(New MultipartRequestParams.jinit_MultipartRequestParams(Self.request).toHashMap())
        Local imageFileItemObject:Object = Self.getRequestHashMap().get(Self.basicItemData_t.IMAGE)
        If HttpFileUploadUtil_S.getInstance().isValid(imageFileItemObject) Then
            Local fileItem_l:FileItem = FileItem(imageFileItemObject)
            If (fileItem_l <> Null) And (fileItem_l.getSize() > 1) Then
                Self.imageFileName_InventoryItemView = HttpRequestUtil_S.getInstance().generateFileName(fileItem_l.getName())
                Local pathData:AbPathData = AbPathData_S.getInstance()
                Local pathUtil_l:PathUtil = PathUtil_S.getInstance()
                Self.mediaData_InventoryItemView_t = MediaData_S.get(pathData.getExtension(Self.imageFileName_InventoryItemView))
                Self.imageFileName_InventoryItemView = pathUtil_l.getWithoutExtension(Self.imageFileName_InventoryItemView)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("Uploaded File Data: ")
                    stringBuffer.append(Self.imageFileName_InventoryItemView)
                    stringBuffer.append(" Extension: ")
                    stringBuffer.append(Self.mediaData_InventoryItemView_t.getName())
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "getFormData()")
                End If
            End If
        End If
        Self.itemInterface_t = jcast_InventoryItemView_iteminterface(New BasicItem.jinit_BasicItem(Self.getRequestHashMap()))
    End Method
    

    Method addDomNodeInterfaces()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local downloadableItem_l:DownloadableItem
        Local size:Int = Self.downloadableItemVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            downloadableItem_l = DownloadableItem(Self.downloadableItemVector.get(index))
            vector.add(New DownloadableItemView.jinit_DownloadableItemView(downloadableItem_l))
                index :+ 1
            Wend
        End If
        Self.addDomNodeInterface(New BasicItemView.jinit_BasicItemView(Self.itemInterface_t, vector))
    End Method
    

    Method getItemInterface:ItemInterface()
        Return Self.itemInterface_t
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
    

    Method processImageFiles()
        Local set_l:Set = Self.getRequestHashMap().keySet()
        Local fieldNameArray:Object[] = set_l.toArray()
        Local size:Int = fieldNameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local fieldName:String = String(fieldNameArray[index])
            If (fieldName).Compare(Self.basicItemData_t.IMAGE) = 0 Then
                Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getWeblisketSession().getStoreName())
                Local inventoryUploadMediaUtil_l:InventoryUploadMediaUtil = New InventoryUploadMediaUtil.jinit_InventoryUploadMediaUtil(storeFrontInterface_l, Self.itemInterface_t)
                Local fileItem_l:FileItem = FileItem(Self.getRequestHashMap().get(Self.basicItemData_t.IMAGE))
                Self.itemInterface_t = inventoryUploadMediaUtil_l.saveFiles(fileItem_l.get(), Self.imageFileName_InventoryItemView, Self.mediaData_InventoryItemView_t)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method setRequestHashMap(requestHashMap:HashMap)
        Self.requestHashMap_InventoryItemView = requestHashMap
    End Method
    

    Method getRequestHashMap:HashMap()
        Return Self.requestHashMap_InventoryItemView
    End Method
End Type

Type InventoryItemView_S
    Global jinst:InventoryItemView_S
    Field TYPE_ID:Int

    Function jc:InventoryItemView_S()
        If jinst = Null Then
            jinst = New InventoryItemView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TYPE_ID = 10
    End Method
End Type

Function jcast_InventoryItemView_iteminterface:ItemInterface(o:Object)
    Return ItemInterface(o)
End Function

