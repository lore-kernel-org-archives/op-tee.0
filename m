Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8EB606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=p7AFbegO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPoC8nd1
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id C441F45522
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985731;
	bh=7uz/ULjbgInXDj2XHkYB5w4A5eKcrGs+cGiGeF/p9b4=;
	h=To:Subject:Date:CC:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From:Reply-To:From;
	b=p7AFbegOChNbxYlgqYyu0tB8ht141OL2SFVDo5qdJ9IWHa5PV+51Ob5537RwKIyM8
	 8ndiwMK7bPKwi3PYAly590JI9m+DWxZKXzQZsv4KTe6VcFXc474sYyLTPOhSKEEfoA
	 EBsWBH5C4uzb7HYKKKAltEbuOygA1vic4exyrQoX4zNHLWSf8UxqryNoVTyW+q1rmM
	 CWTFIevpXS/aw0kfBdN2gA0fqAr9D42oOQFqmknOt6KNVLRKg40wU7tg2CUKCTq/qD
	 TLYntlq0cL0+0+85KEh3gAT+Ok066R2kOfvHcMxuv/khkJBphhGWLMx7T7DaLqIrw6
	 QsWicL5Dy3R0g==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 21C6244ED2
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:42:06 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPoC8nd1;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89F8D60CA0;
	Fri, 11 Dec 2026 10:42:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D441E1F0093B;
	Fri, 11 Dec 2026 10:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985725;
	bh=RYcNth4jT8Ce1Q0ASJBKEacG2Wxgusxl5ru6nvJOYfQ=;
	h=From:To:Cc:Subject:Date;
	b=nPoC8nd1+0mtERe0C6p9zEyLdOe3s6byR2nKMztJ/G9JQ7gd9LogI2c2oaGQqvTGU
	 908SBR7I/TsT2BAtygrAmRj4AF5T8AMPsdRVeN6dwTSZkHLjY/CyxZXDCZ4toiXfeo
	 NciaGEgRhuV91KmL66NtC2YwRuQCbM87+L+EYdyqJuER0C4awHGiCFjmGHfVGeajqh
	 KsPsVs6bqMClEKlJ/StqNMZOkQGjDSnEzSV2owcKTFhiTyn8nN9Lx2g+I7qwhbnGkM
	 ea/ohrN9SMzJ8EyxcCkNjxYVevuliTcveyGMMN6KOcN4cfKqvM872ZAfaGYtuiOUXX
	 +JyvMekA1Df0g==
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 00/10] tee: Fix validation, refcounting, and lifecycle issues
Date: Fri, 11 Dec 2026 10:40:29 +0000
Message-ID: <20261211104200.3403178-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.20 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_TWELVE(0.00)[15];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[kernel.org,gmail.com,collabora.com,vger.kernel.org,lists.infradead.org];
	FREEMAIL_CC(0.00)[oss.qualcomm.com,canonical.com,mediatek.com,kernel.org,vger.kernel.org,lists.trustedfirmware.org,gmail.com];
	DKIM_TRACE(0.00)[kernel.org:+];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	NEURAL_HAM(-0.00)[-1.000];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 21C6244ED2
X-Spamd-Bar: -----
Message-ID-Hash: MYCCDLZAZRJ6L3D2XUSWJBY7XVXEPF6G
X-Message-ID-Hash: MYCCDLZAZRJ6L3D2XUSWJBY7XVXEPF6G
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Aristo Chen <aristo.chen@canonical.com>, Gavin Liu <gavin.liu@mediatek.com>, Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, Rodrigo Zaiden <rodrigoffzz@gmail.com>, Sumit Garg <sumit.garg@kernel.org>, Ulf Hansson <ulfh@kernel.org>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/MYCCDLZAZRJ6L3D2XUSWJBY7XVXEPF6G/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Lee Jones via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Lee Jones <lee@kernel.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series fixes ten input-validation, reference-counting, bounds, and
teardown lifecycle bugs across the TEE core and drivers.

Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: Aristo Chen <aristo.chen@canonical.com>
Cc: Gavin Liu <gavin.liu@mediatek.com>
Cc: Jens Wiklander <jenswi@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: op-tee@lists.trustedfirmware.org
Cc: Rodrigo Zaiden <rodrigoffzz@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>

Lee Jones (10):
  tee: qcomtee: Validate all parameters for TEE_OBJREF_NULL credentials
  tee: qcomtee: Release input objects rather than input buffers on error
  tee: qcomtee: Validate QTEE message buffer offsets and sizes
  tee: qcomtee: Defer tee_device_register() until probe initialisation
    completes
  tee: qcomtee: Release callback input object references on early invoke
    validation errors
  tee: optee: Initialise scan_bus_work in probe and cancel it on removal
  tee: optee: Serialise dynamic protmem pool teardown with
    refcount_dec_and_mutex_lock()
  tee: Reject zero or overflowing page_count in tee_shm_alloc_dma_mem()
  tee: optee: Preserve notification arriving concurrently with wait
    timeout
  tee: optee: Check tee_shm_get_va() errors in
    handle_rpc_func_rpmb_frames()

 drivers/tee/optee/core.c          |  4 +-
 drivers/tee/optee/ffa_abi.c       |  3 ++
 drivers/tee/optee/notif.c         |  3 ++
 drivers/tee/optee/optee_private.h |  1 +
 drivers/tee/optee/protmem.c       | 17 ++++----
 drivers/tee/optee/rpc.c           |  4 ++
 drivers/tee/optee/smc_abi.c       |  3 ++
 drivers/tee/qcomtee/call.c        | 19 +++++----
 drivers/tee/qcomtee/core.c        | 66 +++++++++++++++++++++++++------
 drivers/tee/tee_shm.c             | 15 ++++---
 10 files changed, 100 insertions(+), 35 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

