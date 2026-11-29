' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses ARunnable SimpleProgressActivityInterface ProgressCanvas MidletActivityBase Activity

Type ProgressRunnable Extends ARunnable
    Field midletActivity:SimpleProgressActivityInterface
    Field progressCanvas_t:ProgressCanvas
    

    Method jinit_ProgressRunnable:ProgressRunnable(midletActivity:Activity, progressCanvas_l:ProgressCanvas)
        Self.jinit_ARunnable()
        Local midletActivity2:MidletActivityBase = MidletActivityBase(midletActivity)
        Self.midletActivity = SimpleProgressActivityInterface(midletActivity2)
        Self.progressCanvas_t = progressCanvas_l
        Return Self
    End Method
    

    Method run()
    End Method
End Type

Type ProgressRunnable_S
    Global jinst:ProgressRunnable_S

    Function jc:ProgressRunnable_S()
        If jinst = Null Then
            jinst = New ProgressRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

