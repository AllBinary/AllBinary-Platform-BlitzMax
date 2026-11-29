' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses Visitor DiveAndDirectionalTrackingAI

Type DiveAndDirectionalTrackingAICompositeVisitorFactory Extends JObject

    Method jinit_DiveAndDirectionalTrackingAICompositeVisitorFactory:DiveAndDirectionalTrackingAICompositeVisitorFactory()
        Return Self
    End Method
    

    Method getInstance:Visitor(diveBombAI:DiveAndDirectionalTrackingAI)
        Return Visitor_S.getInstance()
    End Method
End Type

Type DiveAndDirectionalTrackingAICompositeVisitorFactory_S
    Global jinst:DiveAndDirectionalTrackingAICompositeVisitorFactory_S

    Function jc:DiveAndDirectionalTrackingAICompositeVisitorFactory_S()
        If jinst = Null Then
            jinst = New DiveAndDirectionalTrackingAICompositeVisitorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

