' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile
' juses GenericProfileDataWorkerType InputImageType

Type SavedCaptureGenericProfileDataWorkerType Extends GenericProfileDataWorkerType
    Field path_SavedCaptureGenericProfileDataWorkerType:String
    Field lastFrame_SavedCaptureGenericProfileDataWorkerType:Int
    

    Method jinit_SavedCaptureGenericProfileDataWorkerType:SavedCaptureGenericProfileDataWorkerType(name:String, path:String, lastFrame:Int)
        Self.jinit_GenericProfileDataWorkerType(name)
        Self.setPath(path)
        Self.setLastFrame(lastFrame)
        Return Self
    End Method
    

    Method getPath:String()
        Return Self.path_SavedCaptureGenericProfileDataWorkerType
    End Method
    

    Method setPath(path:String)
        Self.path_SavedCaptureGenericProfileDataWorkerType = path
    End Method
    

    Method getLastFrame:Int()
        Return Self.lastFrame_SavedCaptureGenericProfileDataWorkerType
    End Method
    

    Method setLastFrame(lastFrame:Int)
        Self.lastFrame_SavedCaptureGenericProfileDataWorkerType = lastFrame
    End Method
End Type

Type SavedCaptureGenericProfileDataWorkerType_S
    Global jinst:SavedCaptureGenericProfileDataWorkerType_S
    Field SAVED_CAPTURE:SavedCaptureGenericProfileDataWorkerType

    Function jc:SavedCaptureGenericProfileDataWorkerType_S()
        If jinst = Null Then
            jinst = New SavedCaptureGenericProfileDataWorkerType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SAVED_CAPTURE = New SavedCaptureGenericProfileDataWorkerType.jinit_SavedCaptureGenericProfileDataWorkerType("Saved " + InputImageType_S.jc().CAPTURE.getName(), "c:\share\captures\2\", 100)
    End Method
End Type

