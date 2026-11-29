' Generated Code Do Not Modify
' package org.allbinary.string
' juses

Type CommonStateStrings Extends JObject
    Field CONTEXT:String
    Field FINISH:String
    Field CREATE:String
    Field START:String
    Field RESTART:String
    Field RESUME:String
    Field PAUSE:String
    Field STOP:String
    Field DESTROY:String
    Field BIND:String
    Field ON_SAVE_INSTANCE_STATE:String
    Field ON_START_COMMAND:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommonStateStrings()
        Self.CONTEXT = "Context: "
        Self.FINISH = "finish"
        Self.CREATE = "onCreate"
        Self.START = "onStart"
        Self.RESTART = "onRestart"
        Self.RESUME = "onResume"
        Self.PAUSE = "onPause"
        Self.STOP = "onStop"
        Self.DESTROY = "onDestroy"
        Self.BIND = "onBind"
        Self.ON_SAVE_INSTANCE_STATE = "onSaveInstanceState"
        Self.ON_START_COMMAND = "onStartCommand"
    End Method

    Method jinit_CommonStateStrings:CommonStateStrings()
        Self.jfields_CommonStateStrings()
        Return Self
    End Method
End Type

Type CommonStateStrings_S
    Global jinst:CommonStateStrings_S
    Field instance:CommonStateStrings

    Function jc:CommonStateStrings_S()
        If jinst = Null Then
            jinst = New CommonStateStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CommonStateStrings.jinit_CommonStateStrings()
    End Method
    

    Function getInstance:CommonStateStrings()
        Return CommonStateStrings_S.jc().instance
    End Function
End Type

