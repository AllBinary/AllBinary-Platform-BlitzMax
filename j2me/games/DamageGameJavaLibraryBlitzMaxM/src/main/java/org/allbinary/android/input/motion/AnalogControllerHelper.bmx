' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses AnalogControllerConfigurationFactory TimeDelayHelper CollidableDestroyableDamageableLayer Exception

Type AnalogControllerHelper Extends JObject
    Field reduceTimeFactor_AnalogControllerHelper:Int
    Field SCALE_VALUE_AnalogControllerHelper:Int
    Field rightTimeElapsedHelper_AnalogControllerHelper:TimeDelayHelper
    Field leftTimeElapsedHelper_AnalogControllerHelper:TimeDelayHelper
    Field downTimeElapsedHelper_AnalogControllerHelper:TimeDelayHelper
    Field upTimeElapsedHelper_AnalogControllerHelper:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AnalogControllerHelper()
        Self.SCALE_VALUE_AnalogControllerHelper = AnalogControllerConfigurationFactory_S.getInstance().SCALE_VALUE
        Self.rightTimeElapsedHelper_AnalogControllerHelper = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.leftTimeElapsedHelper_AnalogControllerHelper = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.downTimeElapsedHelper_AnalogControllerHelper = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.upTimeElapsedHelper_AnalogControllerHelper = New TimeDelayHelper.jinit_TimeDelayHelper(0)
    End Method
    

    Method jinit_AnalogControllerHelper:AnalogControllerHelper(reduceTimeFactor:Int)
        Self.jfields_AnalogControllerHelper()
        Self.reduceTimeFactor_AnalogControllerHelper = reduceTimeFactor
        Return Self
    End Method
    

    Method right(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer, xAnalogValue:Int)
        Self.rightTimeElapsedHelper_AnalogControllerHelper.delay = ((Self.SCALE_VALUE_AnalogControllerHelper - xAnalogValue) Sar Self.reduceTimeFactor_AnalogControllerHelper)
        If Self.rightTimeElapsedHelper_AnalogControllerHelper.isTimeTNT() Then
            collidableDestroyableDamageableLayer_l.right()
        End If
    End Method
    

    Method left(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer, xAnalogValue:Int)
        Self.leftTimeElapsedHelper_AnalogControllerHelper.delay = ((Self.SCALE_VALUE_AnalogControllerHelper + xAnalogValue) Sar Self.reduceTimeFactor_AnalogControllerHelper)
        If Self.leftTimeElapsedHelper_AnalogControllerHelper.isTimeTNT() Then
            collidableDestroyableDamageableLayer_l.left()
        End If
    End Method
    

    Method up(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer, xAnalogValue:Int)
        Self.upTimeElapsedHelper_AnalogControllerHelper.delay = ((Self.SCALE_VALUE_AnalogControllerHelper - xAnalogValue) Sar Self.reduceTimeFactor_AnalogControllerHelper)
        If Self.upTimeElapsedHelper_AnalogControllerHelper.isTimeTNT() Then
            collidableDestroyableDamageableLayer_l.up()
        End If
    End Method
    

    Method down(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer, xAnalogValue:Int)
        Self.downTimeElapsedHelper_AnalogControllerHelper.delay = ((Self.SCALE_VALUE_AnalogControllerHelper + xAnalogValue) Sar Self.reduceTimeFactor_AnalogControllerHelper)
        If Self.downTimeElapsedHelper_AnalogControllerHelper.isTimeTNT() Then
            collidableDestroyableDamageableLayer_l.down()
        End If
    End Method
End Type

Type AnalogControllerHelper_S
    Global jinst:AnalogControllerHelper_S

    Function jc:AnalogControllerHelper_S()
        If jinst = Null Then
            jinst = New AnalogControllerHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

