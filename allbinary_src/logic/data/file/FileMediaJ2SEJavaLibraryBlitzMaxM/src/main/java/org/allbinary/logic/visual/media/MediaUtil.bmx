' Generated Code Do Not Modify
' package org.allbinary.logic.visual.media
' juses LogUtil Exception ImageIOUtil BufferedImage LogConfigTypes LogConfigTypeFactory HashMap AbFile ImageUtil RenderedImage CommonLabels StringMaker MediaData StdUtil

Type MediaUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MediaUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_MediaUtil:MediaUtil()
        Self.jfields_MediaUtil()
        Return Self
    End Method
    

    Method saveImageFile(originalImageFile:AbFile, newImageFileName:String, category:String, mediaData_l:MediaData, newWidth:Int, newHeight:Int)
        If (originalImageFile = Null) Or (Not originalImageFile.isFile()) Then
            Throw New Exception.jinit_Exception("Original Image File Does Not Exist.")
        End If
        Local bufferedImage_l:BufferedImage = ImageIOUtil_S.read(originalImageFile)
        If bufferedImage_l = Null Then
            Throw New Exception.jinit_Exception("Unable to find ImageReader for this file.")
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local hashMap_l:HashMap = Self.getImageBufferPropertyHashMap(bufferedImage_l)
            Self.logUtil_t.putF("Image Properties: " + hashMap_l.toString(), Self, "saveImageFile()")
        End If
        Local imageFile:AbFile = AbFile_S.createAbFile(category + newImageFileName)
        imageFile.createNewFile()
        Local imageUtil_l:ImageUtil = ImageUtil_S.getInstance()
        Local newBufferedImage:BufferedImage = imageUtil_l.createBufferedImageForSave(bufferedImage_l, newWidth, newHeight)
        Local isWritten:Int = ImageIOUtil_S.write(RenderedImage(newBufferedImage), mediaData_l.getName(), imageFile)
        If (Not isWritten) Then
            Throw New Exception.jinit_Exception("Unable to write.")
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Get Path: ")
            stringBuffer.append(originalImageFile.getPath())
            stringBuffer.append("~nNewImageFileName: ")
            stringBuffer.append(newImageFileName)
            stringBuffer.append("~nCategory: ")
            stringBuffer.append(category)
            stringBuffer.append("~nSave File Type: ")
            stringBuffer.append(mediaData_l.getName())
            stringBuffer.append("~nNew").append(commonLabels_l.WIDTH_LABEL)
            stringBuffer.appendint(newWidth)
            stringBuffer.append("~nNew").append(commonLabels_l.HEIGHT_LABEL)
            stringBuffer.appendint(newHeight)
            stringBuffer.append("~nFile Length: ")
            stringBuffer.appendlong(Long(originalImageFile.length()))
            stringBuffer.append("~nNew File Length: ")
            stringBuffer.appendlong(Long(imageFile.length()))
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "saveImageFile()")
        End If
    End Method
End Type

Type MediaUtil_S
    Global jinst:MediaUtil_S
    Field instance:MediaUtil

    Function jc:MediaUtil_S()
        If jinst = Null Then
            jinst = New MediaUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MediaUtil.jinit_MediaUtil()
    End Method
    

    Function getInstance:MediaUtil()
        Return MediaUtil_S.jc().instance
    End Function
    

    Function getImageBufferPropertyHashMap:HashMap(bufferedImage_l:BufferedImage)
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local propertyStringArray:String[] = bufferedImage_l.getPropertyNames()
        If propertyStringArray <> Null Then
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < propertyStringArray.Length
                Local propertyObject:Object = bufferedImage_l.getProperty(propertyStringArray[index])
                hashMap_l.put(propertyStringArray[index], propertyObject.toString())
                    index :+ 1
                Wend
            End If
        End If
        Return hashMap_l
    End Function
End Type

