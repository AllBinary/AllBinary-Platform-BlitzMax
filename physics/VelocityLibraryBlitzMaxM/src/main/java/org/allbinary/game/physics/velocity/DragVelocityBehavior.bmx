' Generated Code Do Not Modify
' package org.allbinary.game.physics.velocity
' juses VelocityBehaviorBase BasicDecimal BasicVelocityProperties

Type DragVelocityBehavior Extends VelocityBehaviorBase

    Method jinit_DragVelocityBehavior:DragVelocityBehavior()
        Self.jinit_VelocityBehaviorBase()
        Return Self
    End Method
    

    Method reduce(velocityProperties:BasicVelocityProperties, nominator:Int, denominator:Int)
        If velocityProperties.getVelocityXBasicDecimalP().getUnscaled() <> 0:Long Then
            Local basicDecimal_l:BasicDecimal = velocityProperties.getVelocityXBasicDecimalP()
            basicDecimal_l.multiplyint(nominator)
            basicDecimal_l.divideint(denominator)
        End If
        If velocityProperties.getVelocityYBasicDecimalP().getUnscaled() <> 0:Long Then
            Local basicDecimal_l:BasicDecimal = velocityProperties.getVelocityYBasicDecimalP()
            basicDecimal_l.multiplyint(nominator)
            basicDecimal_l.divideint(denominator)
        End If
    End Method
    

    Method reduceX(velocityProperties:BasicVelocityProperties, nominator:Int, denominator:Int)
        Local basicDecimal_l:BasicDecimal = velocityProperties.getVelocityXBasicDecimalP()
        If basicDecimal_l.getUnscaled() <> 0:Long Then
            basicDecimal_l.multiplyint(nominator)
            basicDecimal_l.divideint(denominator)
        End If
    End Method
    

    Method reduceY(velocityProperties:BasicVelocityProperties, nominator:Int, denominator:Int)
        If velocityProperties.getVelocityYBasicDecimalP().getUnscaled() <> 0:Long Then
            Local basicDecimal_l:BasicDecimal = velocityProperties.getVelocityYBasicDecimalP()
            basicDecimal_l.multiplyint(nominator)
            basicDecimal_l.divideint(denominator)
        End If
    End Method
End Type

Type DragVelocityBehavior_S
    Global jinst:DragVelocityBehavior_S
    Field instance:DragVelocityBehavior

    Function jc:DragVelocityBehavior_S()
        If jinst = Null Then
            jinst = New DragVelocityBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DragVelocityBehavior.jinit_DragVelocityBehavior()
    End Method
End Type

