' Generated Code Do Not Modify
' package org.allbinary.math
' juses AngleIncrementInfo AngleFactory

Type AngleIncrementInfoFactory Extends JObject
    Field angleIncrementInfo_AngleIncrementInfoFactory:AngleIncrementInfo[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AngleIncrementInfoFactory()
        Self.angleIncrementInfo_AngleIncrementInfoFactory = New AngleIncrementInfo[AngleFactory_S.getInstance().TOTAL_ANGLE]
    End Method

    Method jinit_AngleIncrementInfoFactory:AngleIncrementInfoFactory()
        Self.jfields_AngleIncrementInfoFactory()
        Return Self
    End Method
    

    Method getAt:AngleIncrementInfo(angleIncrement:Int)
        Local halfAngleIncrement:Int = (angleIncrement Sar 1)
        Local angleIncrementInfo_l:AngleIncrementInfo
        Local angleIncrementInfoCanBeNull:AngleIncrementInfo = Self.angleIncrementInfo_AngleIncrementInfoFactory[halfAngleIncrement]
        If angleIncrementInfoCanBeNull = Null Then
            angleIncrementInfo_l = New AngleIncrementInfo.jinit_AngleIncrementInfo(angleIncrement)
            Self.angleIncrementInfo_AngleIncrementInfoFactory[halfAngleIncrement] = angleIncrementInfo_l
            Return angleIncrementInfo_l
        Else
            angleIncrementInfo_l = angleIncrementInfoCanBeNull
        End If
        Return angleIncrementInfo_l
    End Method
End Type

Type AngleIncrementInfoFactory_S
    Global jinst:AngleIncrementInfoFactory_S
    Field instance:AngleIncrementInfoFactory

    Function jc:AngleIncrementInfoFactory_S()
        If jinst = Null Then
            jinst = New AngleIncrementInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AngleIncrementInfoFactory.jinit_AngleIncrementInfoFactory()
    End Method
    

    Function getInstance:AngleIncrementInfoFactory()
        Return AngleIncrementInfoFactory_S.jc().instance
    End Function
End Type

