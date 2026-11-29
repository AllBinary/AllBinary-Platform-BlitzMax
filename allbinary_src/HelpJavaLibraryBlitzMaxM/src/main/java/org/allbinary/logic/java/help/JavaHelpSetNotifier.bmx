' Generated Code Do Not Modify
' package org.allbinary.logic.java.help
' juses BasicArrayListD BasicArrayList URL HelpSet

Type JavaHelpSetNotifier Extends JObject
    

    Method jinit_JavaHelpSetNotifier:JavaHelpSetNotifier()
        Return Self
    End Method
End Type

Type JavaHelpSetNotifier_S
    Global jinst:JavaHelpSetNotifier_S
    Field vector:BasicArrayList

    Function jc:JavaHelpSetNotifier_S()
        If jinst = Null Then
            jinst = New JavaHelpSetNotifier_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.vector = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Function get:BasicArrayList()
        Return JavaHelpSetNotifier_S.jc().vector
    End Function
    

    Function isNotified:Int(helpSet_l:HelpSet)
        Local isNotified:Int = False
        Local url_l:URL = helpSet_l.getHelpSetURL()
        Local size:Int = JavaHelpSetNotifier_S.jc().vector.size()
        Local urlArray:Object[] = JavaHelpSetNotifier_S.jc().vector.toArray()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local nextURL:URL = URL(urlArray[i])
            If (url_l.toString()).Compare(nextURL.toString()) = 0 Then
                isNotified = True
            End If
                i :+ 1
            Wend
        End If
        JavaHelpSetNotifier_S.jc().vector.add(url_l)
        Return isNotified
    End Function
End Type

