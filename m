Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC435606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=PPygzZvZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=LV7QrigK
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 1255D50384
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798534962;
	bh=i1Qz37GRzSHAPUMVpnehlGGXqz5iHKgRJWKPDrCB+Uo=;
	h=Subject:Date:To:CC:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From:Reply-To:From;
	b=PPygzZvZ38IgazRSNrzgw9K68m9D6277gqD/stheSwPs48UhY7w+NENeV35y17Spo
	 L/zRKBLCbXx9U8UrjWAraDZcHL0HRB3M7nvz02j+NtWBu6HAZ3ygGMJcwDsDVVcNK9
	 6pCIMKstVhDYWDEY2xu2a7KUrlJusEduIGiJCX/8bpQbHjoSjRMegGHdI/113o66x9
	 +/o015B/lbFqlBgZisQpxJUdhWIbnkv0k8Eb0ydHtJRJXORN4oFjtauMzqg/z+yzZr
	 BjzeHwJOFcNclkLVtDXy2oojTWR4Rrs3z2+tToBzScHc+Td2OplYQdn453zppPucVr
	 tovDt+TuGpnQQ==
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 077B850374
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 09:02:34 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=LV7QrigK;
	dkim-atps=neutral
Received: by mx5.sberdevices.ru (Postfix, from userid 993)
	id E5CA5240058; Thu, 24 Dec 2026 12:02:32 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru E5CA5240058
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102952;
	bh=tLPiI9SpHSk+AKsgSDUS4yvnduCIwQFHmO3/RFnjSvY=;
	h=From:Subject:Date:Message-ID:MIME-Version:Content-Type:To:From;
	b=LV7QrigKMXmaLI+0HQ8TROy4Sc9a5Q4MPFa1Mn/gbjcRvts3EtTEG+1/RKCWGAFhT
	 yNw0feUci/CJTRdcQNWQVGW3ROAe6vuJa+6GXH6Cl1gU52TAD/welLTd4xIyUtn3Kk
	 bTvVqD5CdsaHu32msBftVBanEgYqxWWgUpdiDRlZmyqMgbk61QXOjLFCDzqb3BMcTI
	 3GBukYbM24jmHeaTRURINGzbqZ73/1LkKRZQSpmwp2UsqyFeMdloUU4rpTMSwmLy3z
	 j4vJ0bDqgOWwBOni+5fJ+G0EyNoLai/kS89bTpOCFH9ChJiEdVF67wFAE82Crzf+Gb
	 BqjZzj5/5N+nA==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:27 +0300 (MSK)
Subject: [PATCH 0/6] tee: optee: fix shutdown hangs on supplicant RPCs and
 teardown races
Date: Thu, 24 Dec 2026 11:53:05 +0300
Message-ID: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHHdLGsC/x2MywqAIBQFfyXuOsEXLfqVCOlxqrtR0YhA+ves5
 cDMFMpIjEx9Uyjh4szBV1BtQ8sx+R2C18qkpe6U1kaEeAJu49slzCGc7rOyUMZ0VkoLoyzVOCZ
 U5x8P4/O8+Zkz2GgAAAA=
X-Change-ID: 20261223-optee_fix_reboot_hangs-13364004e314
To: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected, bases: 2026/12/24 08:56:00
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: eabachinin@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_uf_ne_domains}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;github.com:7.1.1;salutedevices.com:7.1.1;globalplatform.org:7.1.1;elixir.bootlin.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208754 [Dec 24 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/24 08:02:00 #29043616
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Detected
X-KSMG-LinksScanning: NotDetected, bases: 2026/12/24 08:24:00
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.00 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DMARC_POLICY_ALLOW(-0.50)[salutedevices.com,quarantine];
	R_DKIM_ALLOW(-0.20)[salutedevices.com:s=post];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:210756, ipnet:95.181.183.0/24, country:RU];
	HAS_WP_URI(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-0.998];
	HAS_XOIP(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[salutedevices.com,gmail.com,lists.trustedfirmware.org,vger.kernel.org,linuxtesting.org];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[salutedevices.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 077B850374
X-Spamd-Bar: ---
X-MailFrom: eabachinin@salutedevices.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: XEW2B5URGWMW2FHXCYOCKG5RJE3ZNY6G
X-Message-ID-Hash: XEW2B5URGWMW2FHXCYOCKG5RJE3ZNY6G
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: kernel@salutedevices.com, evgen89bachinin@gmail.com, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, rulkc@linuxtesting.org, Evgeny Bachinin <eabachinin@salutedevices.com>, Pavel Shpakovskiy <pashpakovskii@salutedevices.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/XEW2B5URGWMW2FHXCYOCKG5RJE3ZNY6G/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Evgeny Bachinin via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Evgeny Bachinin <eabachinin@salutedevices.com>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series fixes OP-TEE shutdown issues reproduced & tested on:
* Linux: v6.16.12, v7.0, v7.3
* SoC: Amlogic A1
* OP-TEE: ATOS v 3.8 (based on OPTEE v3.8) with CFG_NUM_THREADS=4
  * ATOS 3.8 has no RPC-ARG capability (rpc_param_count == 0)
* optee-client-4.3.0

OP-TEE's .shutdown() can deadlock reboot indefinitely when clients are
blocked on tee-supplicant RPCs and tee-supplicant is absent or not
servicing requests. optee_shutdown() calls optee_disable_shm_cache(),
OP-TEE answers OPTEE_SMC_DISABLE_SHM_CACHE with EBUSY while any secure
thread is not in THREAD_STATE_FREE, and __optee_disable_shm_cache()
then sleeps in an uninterruptible wait:

  wait_for_completion
  optee_cq_wait_for_completion
  __optee_disable_shm_cache
  optee_shutdown
  platform_shutdown
  device_shutdown
  kernel_restart

A secure thread suspended in a supplicant RPC cannot become free until
that RPC returns. User-space clients default to supp_nowait == false,
so when tee-supplicant is not running, optee_supp_thrd_req() queues the
request and sleeps in wait_for_completion_killable() until a supplicant
appears. If tee-supplicant is only stopped (e.g. SIGSTOP), its
supp->ctx stays non-NULL and requests still queue to request list.
During a raw reboot ("reboot -f"), init's shutdown sequence (SIGKILL of
remaining processes) is skipped, so nobody delivers a fatal signal to
those clients. Their TASK_KILLABLE sleeps are skipped by the hung task
detector, which is why logs usually only show the rebooting thread
above.

=== Overview of the changes

The patch-set wakes clients already blocked in supplicant RPCs by
returning TEEC_ERROR_COMMUNICATION as the supplicant RPC result, so
secure threads resume and unwind (releasing mutexes and shared memory).
At the same time patch-set blocks new client during shutdown

- Patch 1: Moves the (!supp->ctx && ctx->supp_nowait) check under
  supp->mutex in optee_supp_thrd_req(), fixing race between
  optee_supp_release() and optee_supp_thrd_req().

- Patch 2: Maps O_NONBLOCK at open() to supp_nowait for user-space
  clients. Opt-in only; default behavior is unchanged. Patch fixes
  GP non compliant behavior [1] - see below.

- Patch 3: Completes all queued and in-flight requests in supp->idr
  with TEEC_ERROR_COMMUNICATION regardless of supp->ctx (NULL or
  stopped supplicant), including blocking clients queued when no
  supplicant was registered.

- Patch 4: Adds a "shutdown" flag into tee_device to forbid new clients
  during shutdown

- Patch 5: Signalizes about shutting down

- Patch 6: Fixes race between optee_shutdown() and optee_open()

=== GP non compliant behavior

Patch 2 is a non-invasive solution to fix GP non compliant behavior of
Client Applications.

TEE Client API Specification [2] is quoted below

1) TEEC_ORIGIN_COMMS - "The return code is an error that originated
within the underlying communications stack linking the rich OS with the
TEE. These errors are returned by the TEE or surrounding framework, and
the return codes for these error origins must be one of the
explicitly-defined constants in Table 4-2"

API "return" contract of TEEC_OpenSession as example (see 4.5.7):
"The result of this function is returned both in the function
TEEC_Result return code and the return origin, stored in the variable
pointed to by returnOrigin:
* If the return origin is different from TEEC_ORIGIN_TRUSTED_APP, then
  the return code MUST be one of the error codes defined in Table 4-2"

Conclusion: it means that return code MUST be present in any case,
API functions should always terminate with a result, especially when
for that there is appropriate TEEC_ERROR_COMMUNICATION, meaning
"Communication with a remote party failed".

Q&A:
* Can communication stack between REE & TEE work without tee-supplicant
  or optee driver? - Definitely not

2) 4.5.7. TEEC_OpenSession
"The following usage of the API is a programmer error:
* Calling with a context which is not yet initialized".

So look into TEEC_InitializeContext() - see 4.5.2:
"This function initializes a new TEE Context, forming a connection
between this Client Application and the TEE".

Q&A:
* Can stable connection exist without tee-supplicant? - Definitely not
* After tee-supplicant restart will the previous TEEC_Context be
  architecturally the same as with previous supplicant instance? -
  Definitely not, because a lot of underlying communication stack data
  had been already released and re-created.

3) Fundamental Concepts :: 3.2.1. TEE Contexts:
"A TEE Context must be initialized before a Session can be created
between the Client Application and a Trusted Application running within
the TEE which that TEE Context represents. The TEE Context should be
finalized when the connection with the TEE is no longer required,
allowing resources to be released."

Conclusion: it means that when connection is lost (due to supplicant
exit) or not created yet (due to absence of supplicant) the
TEEC_Context can not exist/does not represent any valid system state
anymore, hence in case of tee-supplicant absence TEEC_Context becomes
invalid according to GP specification, that's why TEEC_OpenSession()
and further API-functions' invocations becomes invalid and MUST return
TEEC_ERROR_COMMUNICATION with TEEC_ORIGIN_COMMS

4) 3.1. Design Principles :: Blocking functions
Conclusion: here "blocking" means waiting for the task (see [3] 2.1.2)
to complete, not waiting for the TEE infrastructure to come into
existence.

5) big question: how does TEEC_RequestCancellation conform to GP specs
in OPTEE in case of tee-supplicant absence and CA hanging forever
in uninterruptible sleep?

I have no answer now. May be it is yet another architectural issue
in OPTEE - see [4].

Conclusion: things become much more simpler when CA is supposed to be
supp_nowait=true by design (as intended by GP spec)

6) TEEC Kernel API conforms the GP spec [5]:
"@supp_nowait: <...> It is needed for requests that arises from TEE
        based kernel drivers that should be non-blocking in nature"

Conclusion: actually, TEEC API is also non-blocking in nature by GP
spec

Q&A:
* otherwise why must kernel and userspace API be different in their
  nature?

7) Behavior of other commercial TEE OSes

* Mobicore: even has MC_DRV_ERR_DAEMON_UNREACHABLE [6]
* QSEE (old): AFAIR QSEEComAPI also was non-blocking in the question
  under discussion [7]

Links:
[1] https://github.com/OP-TEE/optee_client/issues/382#issuecomment-2137925615
[2] https://globalplatform.org/wp-content/uploads/2010/07/TEE_Client_API_Specification-V1.0.pdf
[3] https://globalplatform.org/wp-content/uploads/2021/03/GPD_TEE_Internal_Core_API_Specification_v1.3.1_PublicRelease_CC.pdf
[4] https://github.com/OP-TEE/optee_client/issues/395
[5] https://elixir.bootlin.com/linux/v7.3.4/source/include/linux/tee_drv.h#L31
[6] https://github.com/TrustonicNwd/tee-mobicore-driver.daemon/blob/4cb5c5628db8c07e06757928dab5731a2ec820e6/MobiCoreDriverLib/ClientLib/public/MobiCoreDriverApi.h#L87
[7] https://github.com/ubports/qcom-keymaster/blob/19a22563c81b259710eb56a03dfd692667733791/QSEEComAPI.h#L95

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---
Evgeny Bachinin (5):
      tee: optee: close race window with supp.ctx on teardown
      tee_core: allow userland clients to be non-block, satisfying GP spec
      tee_core: forbid new clients during shutdown
      optee: signalize about shutting down
      optee: stop publishing a new supplicant context after shutdown

Pavel Shpakovskiy (1):
      tee: optee: force complete requests to avoid hangs during shutdown

 drivers/tee/optee/core.c    |  5 ++++
 drivers/tee/optee/smc_abi.c | 10 +++++++
 drivers/tee/optee/supp.c    | 22 +++++++++-----
 drivers/tee/tee_core.c      | 71 ++++++++++++++++++++++++++++++++++++++-------
 include/linux/tee_core.h    | 18 ++++++++++--
 include/linux/tee_drv.h     |  3 +-
 6 files changed, 109 insertions(+), 20 deletions(-)
---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261223-optee_fix_reboot_hangs-13364004e314

Best regards,
-- 
Evgeny Bachinin <eabachinin@salutedevices.com>

