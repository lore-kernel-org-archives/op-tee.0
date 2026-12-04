Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D57606A322
	for <op-tee@archiver.kernel.org>; Fri,  4 Dec 2026 07:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BKlb1sQB
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 1BE3C456EE
	for <op-tee@archiver.kernel.org>; Fri,  4 Dec 2026 07:25:46 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BKlb1sQB;
	dkim-atps=neutral
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by lists.trustedfirmware.org (Postfix) with ESMTP id E8F2944F1D
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 07:25:40 +0000 (UTC)
Received: from [10.94.176.68] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id 5E78D20B716E;
	Thu,  3 Dec 2026 23:25:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5E78D20B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796369139;
	bh=ODb8s79WFhoE2+OZ6LkVUHEazbLVMYD6k+J399ZqJJA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BKlb1sQBAYP7/N+o/uZ1fWRZf52kRCsXMTWostmVu2nv60I8hRoHanfSA17rRQRv6
	 y7S0/pGFjqrrwT9FdudJ8eK02wRzF1TVKDaruQ780z44asMNIf+arx4lHifF5pFGzl
	 14fwaqJzJDw45enMujYT4MpoM7aqAbvlyNVLpL6w=
Message-ID: <a3b4a542-df01-4b80-9ae9-a8c91a170626@linux.microsoft.com>
Date: Fri, 4 Dec 2026 12:55:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/14] powercap/dtpm_cpu, hotplug: Update name & callback
 to match the hotplug state
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>,
 Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>,
 Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Anup Patel <apatel@ventanamicro.com>,
 Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle
 <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Chris Packham <chris.packham@alliedtelesis.co.nz>,
 Markus Stockhausen <markus.stockhausen@gmx.de>,
 Sander Vanheule <sander@svanheule.net>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Christian Loehle <christian.loehle@arm.com>, Anup Patel
 <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
 Sumit Garg <sumit.garg@kernel.org>,
 Etienne Carriere <etienne.carriere@linaro.org>,
 Andrew Morton <akpm@linux-foundation.org>, Zqiang
 <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>,
 Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.90 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[microsoft.com:d:+,microsoft.com:s:+];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[microsoft.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[linux.microsoft.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[linux.microsoft.com:s=default];
	ONCE_RECEIVED(0.20)[];
	RCVD_IN_DNSWL_MED(-0.20)[13.77.154.182:from];
	R_SPF_ALLOW(-0.20)[+ip4:13.77.154.182:c];
	RCVD_NO_TLS_LAST(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_TO(0.00)[csail.mit.edu,gmail.com,amd.com,xilinx.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,brainfault.org,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[81];
	FROM_EQ_ENVFROM(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:8075, ipnet:13.64.0.0/11, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_COUNT_ONE(0.00)[1];
	ALIAS_RESOLVED(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_TRACE(0.00)[linux.microsoft.com:+];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: E8F2944F1D
X-Spamd-Bar: ------
Message-ID-Hash: U6A3LWBCXU77I2THSHJM2K25DMT5G26D
X-Message-ID-Hash: U6A3LWBCXU77I2THSHJM2K25DMT5G26D
X-MailFrom: ptsm@linux.microsoft.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/U6A3LWBCXU77I2THSHJM2K25DMT5G26D/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>



On 04-12-2026 00:46, Srivatsa S. Bhat (Microsoft) wrote:
> The powercap dtpm_cpu driver registers a CPU hotplug teardown callback
> at CPUHP_AP_DTPM_CPU_DEAD, but names the state "dtpm_cpu:offline". This
> is misleading because the 'offline' suffix denotes the (teardown-only
> state within the) ONLINE section, and not the PREPARE section where this
> callback actually runs.
> 
> Rename it to "dtpm_cpu:dead", following the naming convention documented
> in Documentation/core-api/cpu_hotplug.rst.
> 
> Also, rename the registered CPU hotplug teardown callback to match the
> state that it is associated with.
> 
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
> 
> Fixes: 4570ddda4338 ("powercap/drivers/dtpm: Encapsulate even more the code")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>   drivers/powercap/dtpm_cpu.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/powercap/dtpm_cpu.c b/drivers/powercap/dtpm_cpu.c
> index 21355db6419d..39dd07bf0380 100644
> --- a/drivers/powercap/dtpm_cpu.c
> +++ b/drivers/powercap/dtpm_cpu.c
> @@ -167,7 +167,7 @@ static struct dtpm_ops dtpm_ops = {
>   	.release	 = pd_release,
>   };
>   
> -static int cpuhp_dtpm_cpu_offline(unsigned int cpu)
> +static int cpuhp_dtpm_cpu_dead(unsigned int cpu)
>   {
>   	struct dtpm_cpu *dtpm_cpu;
>   
> @@ -292,8 +292,8 @@ static int dtpm_cpu_init(void)
>   	 * callbacks at different moments when the CPU online mask is
>   	 * consistent with the power numbers we want to update.
>   	 */
> -	ret = cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:offline",
> -				NULL, cpuhp_dtpm_cpu_offline);
> +	ret = cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:dead",
> +				NULL, cpuhp_dtpm_cpu_dead);
>   	if (ret < 0)
>   		return ret;
>   
> 

Looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
