' Generated Code Do Not Modify
' package views.admin.inventory
' juses LogUtil MediaUtil StoreFrontInterface ItemInterface LogConfigTypes LogConfigTypeFactory StringValidationUtil Exception FileUtil StringMaker URLGLOBALS AbFile AbPathData ByteArrayInputStream UploadMediaSingleton MediaData MediaTypeData CommonStrings

Type InventoryUploadMediaUtil Extends JObject
    Field logUtil_t:LogUtil
    Field mediaUtil_InventoryUploadMediaUtil_t:MediaUtil
    Field LARGEWIDTH_InventoryUploadMediaUtil:Int
    Field LARGEHEIGHT_InventoryUploadMediaUtil:Int
    Field MEDIUMWIDTH_InventoryUploadMediaUtil:Int
    Field MEDIUMHEIGHT_InventoryUploadMediaUtil:Int
    Field SMALLWIDTH_InventoryUploadMediaUtil:Int
    Field SMALLHEIGHT_InventoryUploadMediaUtil:Int
    Field SMALL_InventoryUploadMediaUtil:String
    Field MEDIUM_InventoryUploadMediaUtil:String
    Field LARGE_InventoryUploadMediaUtil:String
    Field storeFrontInterface_InventoryUploadMediaUtil_t:StoreFrontInterface
    Field itemInterface_InventoryUploadMediaUtil_t:ItemInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryUploadMediaUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.mediaUtil_InventoryUploadMediaUtil_t = MediaUtil_S.getInstance()
        Self.LARGEWIDTH_InventoryUploadMediaUtil = 1024
        Self.LARGEHEIGHT_InventoryUploadMediaUtil = 1024
        Self.MEDIUMWIDTH_InventoryUploadMediaUtil = 256
        Self.MEDIUMHEIGHT_InventoryUploadMediaUtil = 256
        Self.SMALLWIDTH_InventoryUploadMediaUtil = 128
        Self.SMALLHEIGHT_InventoryUploadMediaUtil = 128
        Self.SMALL_InventoryUploadMediaUtil = "Small"
        Self.MEDIUM_InventoryUploadMediaUtil = "Medium"
        Self.LARGE_InventoryUploadMediaUtil = "Large"
    End Method
    

    Method jinit_InventoryUploadMediaUtil:InventoryUploadMediaUtil(storeFrontInterface_l:StoreFrontInterface, itemInterface_l:ItemInterface)
        Self.jfields_InventoryUploadMediaUtil()
        Self.storeFrontInterface_InventoryUploadMediaUtil_t = storeFrontInterface_l
        Self.itemInterface_InventoryUploadMediaUtil_t = itemInterface_l
        Return Self
    End Method
    

    Method saveFiles:ItemInterface(byteArray:Int[], fileName:String, mediaData_l:MediaData)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF("Start FileName: " + fileName, Self, "saveFiles()")
        End If
        If StringValidationUtil_S.getInstance().isEmpty(fileName) Then
            Throw New Exception.jinit_Exception("Image File Name Was Null")
        End If
        Local fileUtil_l:FileUtil = FileUtil_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getWebappPath())
        stringBuffer.append(Self.storeFrontInterface_InventoryUploadMediaUtil_t.getCurrentHostNamePath())
        stringBuffer.append(Self.itemInterface_InventoryUploadMediaUtil_t.getCategory())
        Local fullPath:String = stringBuffer.toString()
        Local imageDirectoryFile:AbFile = AbFile_S.createAbFile(fullPath)
        If (Not imageDirectoryFile.isDirectory()) Then
            Throw New Exception.jinit_Exception("Unable to save file to non existant directory")
        End If
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(fullPath)
        stringBuffer.append(fileName)
        stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
        stringBuffer.append(mediaData_l.getName())
        Local originalImageFile:AbFile = AbFile_S.createAbFile(stringBuffer.toString())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF("Saving Original Image: " + JR.str(originalImageFile), Self, "saveFiles()")
        End If
        originalImageFile.createNewFile()
        fileUtil_l.write(New ByteArrayInputStream.jinit_ByteArrayInputStream(byteArray), originalImageFile)
        Local uploadMedia:UploadMediaSingleton = UploadMediaSingleton_S.getInstance()
        Local isMediaSupported:Int = uploadMedia.isWriterSupported(mediaData_l.getName()) Or uploadMedia.isReaderSupported(mediaData_l.getName())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append("Is Image Type: ")
            stringBuffer.append(mediaData_l.getName())
            stringBuffer.append(" supported: ")
            stringBuffer.appendboolean(isMediaSupported)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "saveFiles()")
        End If
        Local defaultMediaData:MediaData = MediaData_S.getDefault()
        Self.setFileNames(fileName)
        If isMediaSupported Then
            Local isMediaResizable:Int = uploadMedia.isWriterMedia(mediaData_l.getName(), MediaTypeData_S.getInstance().RESIZABLE_MEDIA)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append("Is ")
                stringBuffer.append(mediaData_l.toString())
                stringBuffer.append(" Image Resize Supported:")
                stringBuffer.appendboolean(uploadMedia.isSupported(mediaData_l.getName()))
                stringBuffer.append(" WriterMedia: ")
                stringBuffer.appendboolean(isMediaResizable)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "saveFiles()")
            End If
            If isMediaResizable Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                    Self.logUtil_t.putF("Saving Small Image: " + Self.itemInterface_InventoryUploadMediaUtil_t.getSmallImage(), Self, "saveFiles()")
                End If
                Self.mediaUtil_InventoryUploadMediaUtil_t.saveImageFile(originalImageFile, Self.itemInterface_InventoryUploadMediaUtil_t.getSmallImage(), fullPath, mediaData_l, Self.SMALLWIDTH_InventoryUploadMediaUtil, Self.SMALLHEIGHT_InventoryUploadMediaUtil)
                Self.mediaUtil_InventoryUploadMediaUtil_t.saveImageFile(originalImageFile, Self.itemInterface_InventoryUploadMediaUtil_t.getMediumImage(), fullPath, mediaData_l, Self.MEDIUMWIDTH_InventoryUploadMediaUtil, Self.MEDIUMHEIGHT_InventoryUploadMediaUtil)
                Self.mediaUtil_InventoryUploadMediaUtil_t.saveImageFile(originalImageFile, Self.itemInterface_InventoryUploadMediaUtil_t.getLargeImage(), fullPath, mediaData_l, Self.LARGEWIDTH_InventoryUploadMediaUtil, Self.LARGEHEIGHT_InventoryUploadMediaUtil)
            Else
                Local isConvertable:Int = mediaData_l.isConvertableTo(defaultMediaData)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append("Converting: ")
                    stringBuffer.append(defaultMediaData.getName())
                    stringBuffer.append(" into ")
                    stringBuffer.append(mediaData_l.getName())
                    stringBuffer.append(" if Convertable is it: ")
                    stringBuffer.appendboolean(isConvertable)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "saveFiles()")
                End If
                If isConvertable Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                        Self.logUtil_t.putF("Saving Small Image: " + Self.itemInterface_InventoryUploadMediaUtil_t.getSmallImage(), Self, "saveFiles()")
                    End If
                    Self.mediaUtil_InventoryUploadMediaUtil_t.saveImageFile(originalImageFile, Self.itemInterface_InventoryUploadMediaUtil_t.getSmallImage(), fullPath, defaultMediaData, Self.SMALLWIDTH_InventoryUploadMediaUtil, Self.SMALLHEIGHT_InventoryUploadMediaUtil)
                    Self.mediaUtil_InventoryUploadMediaUtil_t.saveImageFile(originalImageFile, Self.itemInterface_InventoryUploadMediaUtil_t.getMediumImage(), fullPath, defaultMediaData, Self.MEDIUMWIDTH_InventoryUploadMediaUtil, Self.MEDIUMHEIGHT_InventoryUploadMediaUtil)
                    Self.mediaUtil_InventoryUploadMediaUtil_t.saveImageFile(originalImageFile, Self.itemInterface_InventoryUploadMediaUtil_t.getLargeImage(), fullPath, defaultMediaData, Self.LARGEWIDTH_InventoryUploadMediaUtil, Self.LARGEHEIGHT_InventoryUploadMediaUtil)
                Else
                    Local smallImageFile:AbFile = AbFile_S.createAbFile(Self.itemInterface_InventoryUploadMediaUtil_t.getSmallImage())
                    smallImageFile.createNewFile()
                    fileUtil_l.write(New ByteArrayInputStream.jinit_ByteArrayInputStream(byteArray), smallImageFile)
                    Local mediumImageFile:AbFile = AbFile_S.createAbFile(Self.itemInterface_InventoryUploadMediaUtil_t.getMediumImage())
                    smallImageFile.createNewFile()
                    fileUtil_l.write(New ByteArrayInputStream.jinit_ByteArrayInputStream(byteArray), mediumImageFile)
                    Local largeImageFile:AbFile = AbFile_S.createAbFile(Self.itemInterface_InventoryUploadMediaUtil_t.getSmallImage())
                    largeImageFile.createNewFile()
                    fileUtil_l.write(New ByteArrayInputStream.jinit_ByteArrayInputStream(byteArray), largeImageFile)
                End If
            End If
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.END_, Self, "saveFiles()")
        End If
        Return Self.itemInterface_InventoryUploadMediaUtil_t
    End Method
    

    Method setFileNames(fileName:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.itemInterface_InventoryUploadMediaUtil_t.getId())
        stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
        stringBuffer.append(MediaData_S.getDefault().getName())
        Local END_:String = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(fileName)
        stringBuffer.append(Self.SMALL_InventoryUploadMediaUtil)
        stringBuffer.append(END_)
        Local newImageFileName:String = stringBuffer.toString()
        Self.itemInterface_InventoryUploadMediaUtil_t.setSmallImage(newImageFileName)
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(fileName)
        stringBuffer.append(Self.MEDIUM_InventoryUploadMediaUtil)
        stringBuffer.append(END_)
        newImageFileName = stringBuffer.toString()
        Self.itemInterface_InventoryUploadMediaUtil_t.setMediumImage(newImageFileName)
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(fileName)
        stringBuffer.append(Self.LARGE_InventoryUploadMediaUtil)
        stringBuffer.append(END_)
        newImageFileName = stringBuffer.toString()
        Self.itemInterface_InventoryUploadMediaUtil_t.setLargeImage(newImageFileName)
    End Method
End Type

Type InventoryUploadMediaUtil_S
    Global jinst:InventoryUploadMediaUtil_S

    Function jc:InventoryUploadMediaUtil_S()
        If jinst = Null Then
            jinst = New InventoryUploadMediaUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

