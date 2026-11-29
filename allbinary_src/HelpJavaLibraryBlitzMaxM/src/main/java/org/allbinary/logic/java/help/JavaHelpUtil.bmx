' Generated Code Do Not Modify
' package org.allbinary.logic.java.help
' juses LogUtil Point Dimension ActionEvent JLabel CommonStrings File URI URL Exception HelpSet HelpBroker CSH

Type JavaHelpUtil Extends JObject
    Field logUtil_t:LogUtil
    Field point_JavaHelpUtil_t:Point
    Field dimension_JavaHelpUtil_t:Dimension
    Field contextSensitiveHelpActionEvent_JavaHelpUtil:ActionEvent
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_JavaHelpUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.point_JavaHelpUtil_t = New Point.jinit_Point(0, 0)
        Self.dimension_JavaHelpUtil_t = New Dimension.jinit_Dimension(640, 480)
        Self.contextSensitiveHelpActionEvent_JavaHelpUtil = New ActionEvent.jinit_ActionEvent(New JLabel.jinit_JLabel(), ActionEvent_S.jc().ACTION_FIRST, Null)
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_JavaHelpUtil:JavaHelpUtil()
        Self.jfields_JavaHelpUtil()
        Return Self
    End Method
    

    Method getHelpSet:HelpSet(filePath:String)
        Try
            Local helpSetURI:URI = New File.jinit_File(filePath).toURI()
            Local helpSetURL:URL = helpSetURI.toURL()
            Return Self.getHelpSet(helpSetURL)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, JavaHelpUtil_S.getInstance(), "set", e)
            Return Null
        End Try
        Return Null
    End Method
    

    Method getHelpSet:HelpSet(url_l:URL)
        Try
            Return New HelpSet.jinit_HelpSet(Null, url_l)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, JavaHelpUtil_S.getInstance(), "set", e)
            Return Null
        End Try
        Return Null
    End Method
    

    Method show(helpSet_l:HelpSet)
        Try
            Local helpBroker_l:HelpBroker = helpSet_l.createHelpBroker()
            helpBroker_l.setLocation(Self.point_JavaHelpUtil_t)
            helpBroker_l.setSize(Self.dimension_JavaHelpUtil_t)
            New DisplayHelpFromSource.jinit_DisplayHelpFromSource(helpBroker_l).actionPerformed(Self.contextSensitiveHelpActionEvent_JavaHelpUtil)
            Self.logUtil_t.putF("CSH Action", JavaHelpUtil_S.getInstance(), "show")
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, JavaHelpUtil_S.getInstance(), "show", e)
        End Try
    End Method
End Type

Type JavaHelpUtil_S
    Global jinst:JavaHelpUtil_S
    Field instance:JavaHelpUtil

    Function jc:JavaHelpUtil_S()
        If jinst = Null Then
            jinst = New JavaHelpUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New JavaHelpUtil.jinit_JavaHelpUtil()
    End Method
    

    Function getInstance:JavaHelpUtil()
        Return JavaHelpUtil_S.jc().instance
    End Function
    

    Function main(args:String[])
        Try
            Local javaHelpUtil_l:JavaHelpUtil = JavaHelpUtil_S.getInstance()
            javaHelpUtil_l.show(javaHelpUtil_l.getHelpSet("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))
        Catch e:Exception
        End Try
    End Function
End Type

