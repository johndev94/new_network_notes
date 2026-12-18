## ACS3 Trial Licence Activation Failure

**Date:** 17/12/2026  
**Affected MyVigor version:** 2.6.0.3  
**Affected ACS versions:** 3.8.3 / 3.8.4 reported  
**Status:** Fix developed, awaiting MyVigor 2.6.1 release.


In case any customers have an issue activating a VigorACS trial. Symptom is new install of ACS > unable to activate trial. Work around is a DB update. [https://gitea.draytek.com/FAE/CF/issues/9505](https://gitea.draytek.com/FAE/CF/issues/9505 "https://gitea.draytek.com/fae/cf/issues/9505")

502691 - 
That he is happy, reboot it all and not make any changes. 

### Issue

New ACS3 installations on Ubuntu are experiencing issues activating trial licences through MyVigor.

- ACS installation completes successfully.
    
- Login and redirection to MyVigor work correctly.
    
- ACS registration with MyVigor succeeds.
    
- Trial licence activation fails.
    
- Subsequent attempts may generate a new serial number for the same ACS installation.
    

The issue has been reproduced by FAE and acknowledged by engineering.

### Confirmed workaround

1. Install ACS3 and log in.
    
2. Register ACS3 with MyVigor.
    
3. Take note of the serial number assigned by MyVigor.
    
4. Back up the ACS database before making changes.
    
5. Access MySQL using the following command:
    

```
/usr/local/mysql/bin/mysql --defaults-file=/usr/local/mysql/my.cnf -uroot -p
```

6. Select the ACS database:
    

```
USE tr069;
```

7. Check the existing serial number table:
    

```
SELECT * FROM syssn;
```

8. If the required entry is missing, insert the serial number assigned by MyVigor:
    

```
INSERT INTO syssn (id, data) VALUES (1, 'ACS32612000xx');
```

Replace the example serial number with the actual serial number assigned by MyVigor.

9. Verify the entry:
    

```
SELECT * FROM syssn;
```

10. Stop and restart the ACS service.
    
11. Log back into ACS and proceed to MyVigor.
    
12. Activate the trial licence again.
    

The workaround has been tested successfully by FAE.

### Additional observations

The registration date and licence start date were displayed as one day ahead of the actual date. This has been reported, but the cause has not yet been confirmed.

### Permanent fix

Engineering has confirmed that a fix has been developed and is scheduled for MyVigor 2.6.1.

### Internal references

- [FAE/CF #9505](https://gitea.draytek.com/FAE/CF/issues/9505)
    
- [RD8/MyVigor #882](https://gitea.draytek.com/rd8/myvigor/issues/882)
    

**Action:** Keep this workaround available for customers experiencing ACS3 trial licence activation failures until MyVigor 2.6.1 is released.