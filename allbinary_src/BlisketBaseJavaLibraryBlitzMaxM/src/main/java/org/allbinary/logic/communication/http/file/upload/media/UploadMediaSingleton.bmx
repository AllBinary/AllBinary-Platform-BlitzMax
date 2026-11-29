' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.file.upload.media
' juses LogUtil CommonStrings HashMap StdUtil MediaData Set MediaIOUtil MediaTypeData LogConfigTypes LogConfigTypeFactory StringMaker

Type UploadMediaSingleton Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field readerFileTypesHashMap_UploadMediaSingleton:HashMap
    Field writerFileTypesHashMap_UploadMediaSingleton:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UploadMediaSingleton()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_UploadMediaSingleton:UploadMediaSingleton()
        Self.jfields_UploadMediaSingleton()
        Self.readerFileTypesHashMap_UploadMediaSingleton = StdUtil_S.getInstance().createHashMap()
        Self.writerFileTypesHashMap_UploadMediaSingleton = StdUtil_S.getInstance().createHashMap()
        Local hashMap_l:HashMap = MediaData_S.toHashMap()
        Local set_l:Set = hashMap_l.keySet()
        Local mediaDataNameArray:Object[] = set_l.toArray()
        Local size:Int = mediaDataNameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local mediaDataName:String = String(mediaDataNameArray[index])
            Local mediaData_l:MediaData = MediaData(hashMap_l.get(mediaDataName))
            Self.readerFileTypesHashMap_UploadMediaSingleton.put(mediaData_l.getName(), mediaData_l.getType())
                index :+ 1
            Wend
        End If
        Local mediaIOUtil_l:MediaIOUtil = MediaIOUtil_S.getInstance()
        Local RESIZABLE_MEDIA:String = MediaTypeData_S.getInstance().RESIZABLE_MEDIA
        Local readerFileTypes:String[] = mediaIOUtil_l.getReaderFormatNames()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < readerFileTypes.Length
            Self.readerFileTypesHashMap_UploadMediaSingleton.put(readerFileTypes[index], RESIZABLE_MEDIA)
                index :+ 1
            Wend
        End If
        Local writerFileTypes:String[] = mediaIOUtil_l.getWriterFormatNames()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < writerFileTypes.Length
            Self.writerFileTypesHashMap_UploadMediaSingleton.put(writerFileTypes[index], RESIZABLE_MEDIA)
                index :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Supported Media Readers: ")
            stringBuffer.append(Self.readerFileTypesHashMap_UploadMediaSingleton.toString())
            stringBuffer.append(" Writers: ")
            stringBuffer.append(Self.writerFileTypesHashMap_UploadMediaSingleton.toString())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method isReaderSupported:Int(mediaFileType:String)
        Return Self.readerFileTypesHashMap_UploadMediaSingleton.containsKey(mediaFileType)
    End Method
    

    Method isWriterSupported:Int(mediaFileType:String)
        Return Self.readerFileTypesHashMap_UploadMediaSingleton.containsKey(mediaFileType)
    End Method
    

    Method isSupported:Int(mediaFileType:String)
        Return (Self.isReaderSupported(mediaFileType) And Self.isWriterSupported(mediaFileType))
    End Method
    

    Method isMedia:Int(mediaFileType:String, aMediaType:String)
        Return (Self.isReaderMedia(mediaFileType, aMediaType) And Self.isWriterMedia(mediaFileType, aMediaType))
    End Method
    

    Method isReaderMedia:Int(mediaFileType:String, aMediaType:String)
        Return Self.isMedia(mediaFileType, aMediaType, Self.readerFileTypesHashMap_UploadMediaSingleton)
    End Method
    

    Method isWriterMedia:Int(mediaFileType:String, aMediaType:String)
        Return Self.isMedia(mediaFileType, aMediaType, Self.writerFileTypesHashMap_UploadMediaSingleton)
    End Method
    

    Method isMedia:Int(mediaFileType:String, aMediaType:String, hashMap_l:HashMap)
        If hashMap_l.containsKey(mediaFileType) Then
            Local mediaType:String = String(hashMap_l.get(mediaFileType))
            If (mediaType).Compare(aMediaType) = 0 Then
                Return True
            Else
                Return False
            End If
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type UploadMediaSingleton_S
    Global jinst:UploadMediaSingleton_S
    Field uploadMedia:UploadMediaSingleton

    Function jc:UploadMediaSingleton_S()
        If jinst = Null Then
            jinst = New UploadMediaSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:UploadMediaSingleton()
        If UploadMediaSingleton_S.jc().uploadMedia = Null Then
            UploadMediaSingleton_S.jc().uploadMedia = New UploadMediaSingleton.jinit_UploadMediaSingleton()
        End If
        Return UploadMediaSingleton_S.jc().uploadMedia
    End Function
End Type

