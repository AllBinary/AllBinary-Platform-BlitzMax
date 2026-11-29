' Generated Code Do Not Modify
' package org.allbinary.graphics.pipeline
' juses MyRandomFactory AngleFactory BasicGraphicsPipeline BasicArrayList Exception

Type RandomRotationFactory Extends JObject
    Field myRandomFactory_RandomRotationFactory_t:MyRandomFactory
    Field angleFactory_RandomRotationFactory_t:AngleFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RandomRotationFactory()
        Self.myRandomFactory_RandomRotationFactory_t = MyRandomFactory_S.getInstance()
        Self.angleFactory_RandomRotationFactory_t = AngleFactory_S.getInstance()
    End Method

    Method jinit_RandomRotationFactory:RandomRotationFactory()
        Self.jfields_RandomRotationFactory()
        Return Self
    End Method
    

    Method getInstanceList:BasicArrayList(vector:BasicArrayList, howMuch:Int)
        Local graphicsPipe:BasicGraphicsPipeline = New BasicGraphicsPipeline.jinit_BasicGraphicsPipeline(vector)
        graphicsPipe.createMatrix()
        graphicsPipe.rotateToAngle(Self.angleFactory_RandomRotationFactory_t.getAt(Self.getNextRandomAngle(howMuch)))
        Return graphicsPipe.getMatrix()
    End Method
    

    Method getNextRandomAngle:Int(howMuch:Int)
        Return Self.myRandomFactory_RandomRotationFactory_t.getNextInt(howMuch * 10)
    End Method
End Type

Type RandomRotationFactory_S
    Global jinst:RandomRotationFactory_S
    Field instance:RandomRotationFactory

    Function jc:RandomRotationFactory_S()
        If jinst = Null Then
            jinst = New RandomRotationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RandomRotationFactory.jinit_RandomRotationFactory()
    End Method
    

    Function getInstance:RandomRotationFactory()
        Return RandomRotationFactory_S.jc().instance
    End Function
End Type

