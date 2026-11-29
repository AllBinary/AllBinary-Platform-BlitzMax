' Generated Code Do Not Modify
' package org.allbinary.image
' juses LogUtil EventQueue ARunnable CommonStrings ImageToolJFrame Exception

Type ImageTool Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageTool()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ImageTool:ImageTool()
        Self.jfields_ImageTool()
        Return Self
    End Method
End Type

Type ImageTool_S
    Global jinst:ImageTool_S

    Function jc:ImageTool_S()
        If jinst = Null Then
            jinst = New ImageTool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        EventQueue_S.invokeLater(New ImageTool_j1.jinit_ImageTool_j1(Null))
    End Function
End Type

Type ImageTool_j1 Extends ARunnable
    Field jouter:ImageTool

    Method jinit_ImageTool_j1:ImageTool_j1(jouter:ImageTool)
        Self.jouter = jouter
        Self.jinit_ARunnable()
        Return Self
    End Method


            Method run()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Try
                    logUtil_l.putF(commonStrings_l.START, Self, commonStrings_l.RUN)
                    New ImageToolJFrame.jinit_ImageToolJFrame().setVisible(True)
                Catch e:Exception
                    logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.RUN, e)
                End Try
            End Method
End Type

