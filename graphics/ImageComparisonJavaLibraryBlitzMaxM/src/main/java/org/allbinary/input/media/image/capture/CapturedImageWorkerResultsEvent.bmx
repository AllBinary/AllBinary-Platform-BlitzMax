' Generated Code Do Not Modify
' package org.allbinary.input.media.image.capture
' juses AllBinaryEventObject JLong BufferedImage

Type CapturedImageWorkerResultsEvent Extends AllBinaryEventObject
    Field frame_CapturedImageWorkerResultsEvent:JLong
    Field bufferedImage_CapturedImageWorkerResultsEvent_t:BufferedImage
    

    Method jinit_CapturedImageWorkerResultsEvent:CapturedImageWorkerResultsEvent(anyType:Object, frame:JLong, bufferedImage_l:BufferedImage)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.frame_CapturedImageWorkerResultsEvent = frame
        Self.setBufferedImage(bufferedImage_l)
        Return Self
    End Method
    

    Method getBufferedImage:BufferedImage()
        Return Self.bufferedImage_CapturedImageWorkerResultsEvent_t
    End Method
    

    Method setBufferedImage(bufferedImage_l:BufferedImage)
        Self.bufferedImage_CapturedImageWorkerResultsEvent_t = bufferedImage_l
    End Method
    

    Method getFrame:JLong()
        Return Self.frame_CapturedImageWorkerResultsEvent
    End Method
End Type

Type CapturedImageWorkerResultsEvent_S
    Global jinst:CapturedImageWorkerResultsEvent_S

    Function jc:CapturedImageWorkerResultsEvent_S()
        If jinst = Null Then
            jinst = New CapturedImageWorkerResultsEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

