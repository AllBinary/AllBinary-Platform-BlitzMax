' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic
' juses BasicArrayList GenericProfileDataWorkerType SavedCaptureImagesWorker SavedCaptureGenericProfileDataWorkerType ScreenCaptureImagesWorker Exception CaptureWorkerInterface GenericProfile

Type GenericProfileCaptureWorkerFactory Extends JObject
    

    Method jinit_GenericProfileCaptureWorkerFactory:GenericProfileCaptureWorkerFactory()
        Return Self
    End Method
End Type

Type GenericProfileCaptureWorkerFactory_S
    Global jinst:GenericProfileCaptureWorkerFactory_S

    Function jc:GenericProfileCaptureWorkerFactory_S()
        If jinst = Null Then
            jinst = New GenericProfileCaptureWorkerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:CaptureWorkerInterface(genericProfile_l:GenericProfile)
        Local vector:BasicArrayList = genericProfile_l.getGenericProfileDataWorkerTypeVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local genericProfileDataWorkerType_l:GenericProfileDataWorkerType = GenericProfileDataWorkerType(vector.get(index))
            If genericProfileDataWorkerType_l = GenericProfileDataWorkerType_S.jc().SCREEN_CAPTURE Then
                Return New ScreenCaptureImagesWorker.jinit_ScreenCaptureImagesWorker()
            ElseIf genericProfileDataWorkerType_l = GenericProfileDataWorkerType_S.jc().SAVED_CAPTURE Then
                Return New SavedCaptureImagesWorker.jinit_SavedCaptureImagesWorker(SavedCaptureGenericProfileDataWorkerType(genericProfileDataWorkerType_l))
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception("No CaptureWorkerInterface specified in GenericProfile")
    End Function
End Type

